/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/// The interface between patterns and the shaders that draw them.
///
/// A pattern written against this interface can be drawn by any primitive
/// shader that includes this file before its own code, for example ps_quad
/// and path_tile_prim. The pattern defines the following entry points:
/// - void pattern_vertex(PatternInput info)
/// - vec4 pattern_fragment(vec4 base_color)
///
/// Patterns that need data specific to quads use the PrimitiveInfo entry
/// point of ps_quad instead, and must not include this file.

#define WR_PATTERN_INPUT

#ifdef WR_VERTEX_SHADER

struct PatternInput {
    // The position of the vertex in the pattern's coordinate space.
    highp vec2 local_pos;
    // Pattern-specific data, typically gpu buffer addresses.
    highp ivec2 pattern_input;
};

#endif
