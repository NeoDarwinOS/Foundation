/*
 * Copyright (C) 2026, Samuel Zormeister.
 *
 * This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at https://mozilla.org/MPL/2.0/.
 */

/* TODO: fixup Foundation/Foundation.h, and also consolidate a FoundationInternal header, or something. */
#import <Foundation/Foundation.h>

#import "NSZone.h"

#if TARGET_OS_MAC

#include <malloc/malloc.h>

/// make this slightly look less ugly...
#define TO_NSZONE(x) ((NSZone *)x)
#define TO_MALLOC_ZONE(x) ((malloc_zone_t *)x)

NSZone *
NSCreateZone(NSUInteger startSize, NSUInteger granule, BOOL canFree)
{
    return TO_NSZONE(malloc_create_zone(startSize, 0));
}

NSZone *
NSDefaultMallocZone(void) {
    return TO_NSZONE(malloc_default_zone());
}

#endif // TARGET_OS_MAC

/// This should be ported to Linux in the future
