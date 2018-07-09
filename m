From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: set qt plugin paths in wrapper
Date: Mon, 09 Jul 2018 17:07:05 +0000
Message-ID: <43149.c403550218@nixpkgs.nixlore.dev>
In-Reply-To: <43149@nixpkgs.nixlore.dev>
References: <43149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43149#issuecomment-403550218
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst That's strange. Here's the output when running on my machine:

```
zoom started.
Qt: Session management error: Could not open network socket
[CZPClientLogMgr::LogClientEnvironment] [MacAddr: E4:B3:18:AD:BE:70][client: Linux][OS: NixOS 18.09pre144959.be1461fc0ab (Jellyfish)][Hardware: CPU Core:2 Fre
nquency:2.6 G Memory size:19809MB CPU Brand:Intel(R) Core(TM) i7-6600U CPU @ 2.60GHz GPU Brand:][Req ID: ]                                                   
Linux Client Version is 2.2.128200.0702
QSG_RENDER_LOOP is 
XDG_CURRENT_DESKTOP = GNOME;   GDMSESSION = gnome3
Graphics Card Info:: 00:02.0 VGA compatible controller: Intel Corporation Skylake GT2 [HD Graphics 520] (rev 07)
Zoom package arch is 64bit, runing OS arch is x86_64
AppIconMgr::systemDesktopName log Desktop Name: gnome3 
qt.scenegraph.general: QSG: basic render loop
qt.scenegraph.general: Using sg animation driver
qt.scenegraph.general: texture atlas dimensions: 1024x512
qt.scenegraph.general: R/G/B/A Buffers:   8 8 8 8
qt.scenegraph.general: Depth Buffer:      24
qt.scenegraph.general: Stencil Buffer:    8
qt.scenegraph.general: Samples:           -1
qt.scenegraph.general: GL_VENDOR:         Intel Open Source Technology Center
qt.scenegraph.general: GL_RENDERER:       Mesa DRI Intel(R) HD Graphics 520 (Skylake GT2) 
qt.scenegraph.general: GL_VERSION:        3.0 Mesa 18.0.3
qt.scenegraph.general: GL_EXTENSIONS:     GL_ARB_shader_image_load_store GL_EXT_framebuffer_sRGB GL_ARB_vertex_buffer_object GL_ARB_shader_texture_image_sampl
es GL_ARB_shader_stencil_export GL_ARB_ES2_compatibility GL_ATI_texture_float GL_ARB_texture_compression_bptc GL_ARB_pipeline_statistics_query GL_ARB_shading_
language_100 GL_EXT_compiled_vertex_array GL_EXT_copy_texture GL_ARB_get_program_binary GL_ARB_texture_query_levels GL_ARB_separate_shader_objects GL_NV_texge
n_reflection GL_ARB_map_buffer_range GL_ARB_texture_compression_rgtc GL_ARB_uniform_buffer_object GL_OES_EGL_image GL_ARB_vertex_program GL_IBM_texture_mirror
ed_repeat GL_EXT_polygon_offset_clamp GL_EXT_separate_specular_color GL_KHR_context_flush_control GL_ARB_multi_bind GL_EXT_draw_instanced GL_ARB_framebuffer_o
bject GL_NV_packed_depth_stencil GL_EXT_texture_compression_rgtc GL_ARB_cull_distance GL_EXT_stencil_wrap GL_EXT_texture_filter_anisotropic GL_INTEL_performan
ce_query GL_ARB_shader_draw_parameters GL_ARB_shader_atomic_counters GL_ARB_stencil_texturing GL_ARB_texture_filter_anisotropic GL_ARB_sample_shading GL_ARB_c
onservative_depth GL_EXT_texture_env_combine GL_EXT_timer_query GL_ARB_shading_language_packing GL_NV_primitive_restart GL_ARB_shader_atomic_counter_ops GL_AM
D_conservative_depth GL_EXT_transform_feedback GL_ARB_vertex_array_object GL_ARB_texture_float GL_ARB_texture_non_power_of_two GL_EXT_texture_sRGB_decode GL_I
NGR_blend_func_separate GL_ARB_shadow GL_ARB_multisample GL_ARB_draw_elements_base_vertex GL_EXT_framebuffer_multisample_blit_scaled GL_EXT_texture_sRGB GL_AR
B_texture_compression GL_EXT_draw_buffers2 GL_ARB_derivative_control GL_ARB_compressed_texture_pixel_storage GL_ARB_texture_view GL_ARB_color_buffer_float GL_
IBM_multimode_draw_arrays GL_ARB_fragment_program GL_ARB_vertex_attrib_binding GL_ARB_clip_control GL_KHR_blend_equation_advanced GL_KHR_blend_equation_advanc
ed_coherent GL_SGIS_texture_lod GL_ARB_seamless_cube_map GL_ARB_shader_storage_buffer_object GL_ARB_ES3_compatibility GL_ARB_draw_buffers_blend GL_EXT_stencil
_two_side GL_ATI_draw_buffers GL_ARB_texture_rectangle GL_ARB_polygon_offset_clamp GL_ARB_sync GL_ARB_transform_feedback2 GL_ARB_map_buffer_alignment GL_ARB_t
ransform_feedback3 GL_ARB_vertex_array_bgra GL_ARB_vertex_shader GL_S3_s3tc GL_ARB_debug_output GL_ARB_shader_bit_encoding GL_ARB_texture_storage_multisample 
GL_NV_blend_square GL_ARB_texture_cube_map GL_AMD_draw_buffers_blend GL_EXT_multi_draw_arrays GL_ARB_shader_texture_lod GL_EXT_texture_env_add GL_ANGLE_textur
e_compression_dxt3 GL_ARB_sampler_objects GL_ANGLE_texture_compression_dxt5 GL_EXT_blend_subtract GL_EXT_bgra GL_EXT_texture_snorm GL_ARB_transpose_matrix GL_
ARB_internalformat_query GL_AMD_shader_stencil_export GL_MESA_texture_signed_rgba GL_ARB_texture_cube_map_array GL_EXT_draw_range_elements GL_ARB_provoking_ve
rtex GL_EXT_texture_integer GL_ARB_transform_feedback_instanced GL_ARB_clear_texture GL_ARB_texture_rg GL_EXT_blend_func_separate GL_ARB_fragment_shader GL_AR
B_shader_objects GL_ARB_occlusion_query GL_ARB_shading_language_420pack GL_ARB_depth_texture GL_ARB_shader_image_size GL_ARB_texture_multisample GL_ARB_textur
e_env_add GL_EXT_packed_pixels GL_EXT_texture_rectangle GL_EXT_shader_samples_identical GL_MESA_window_pos GL_EXT_blend_equation_separate GL_SUN_multi_draw_ar
rays GL_ARB_draw_instanced GL_ARB_conditional_render_inverted GL_EXT_vertex_array_bgra GL_ARB_program_interface_query GL_ARB_texture_gather GL_ARB_arrays_of_a
rrays GL_ARB_texture_env_dot3 GL_EXT_fog_coord GL_ARB_compute_shader GL_EXT_abgr GL_EXT_texture_compression_s3tc GL_ARB_robust_buffer_access_behavior GL_ARB_i
nternalformat_query2 GL_EXT_packed_depth_stencil GL_EXT_polygon_offset GL_EXT_texture_cube_map GL_ARB_point_sprite GL_ARB_texture_border_clamp GL_ARB_instance
d_arrays GL_ARB_texture_env_crossbar GL_KHR_debug GL_ARB_buffer_storage GL_ARB_half_float_vertex GL_EXT_texture_compression_dxt1 GL_IBM_rasterpos_clip GL_NV_l
ight_max_exponent GL_NV_conditional_render GL_ARB_vertex_type_10f_11f_11f_rev GL_ARB_shader_precision GL_ARB_window_pos GL_EXT_provoking_vertex GL_ARB_point_p
arameters GL_EXT_texture3D GL_ARB_depth_clamp GL_AMD_shader_trinary_minmax GL_EXT_shadow_funcs GL_AMD_seamless_cubemap_per_texture GL_ARB_framebuffer_no_attac
hments GL_ARB_query_buffer_object GL_EXT_rescale_normal GL_KHR_robustness GL_NV_texture_rectangle GL_3DFX_texture_compression_FXT1 GL_ARB_pixel_buffer_object 
GL_MESA_pack_invert GL_NV_texture_env_combine4 GL_SGIS_generate_mipmap GL_EXT_shader_integer_mix GL_EXT_packed_float GL_ARB_vertex_type_2_10_10_10_rev GL_ATI_
blend_equation_separate GL_KHR_texture_compression_astc_ldr GL_EXT_texture_object GL_EXT_texture_env_dot3 GL_EXT_gpu_program_parameters GL_EXT_subtexture GL_E
XT_vertex_array GL_NV_texture_barrier GL_ARB_get_texture_sub_image GL_EXT_framebuffer_multisample GL_ARB_occlusion_query2 GL_NV_depth_clamp GL_SGIS_texture_bo
rder_clamp GL_EXT_blend_color GL_ARB_explicit_uniform_location GL_APPLE_packed_pixels GL_EXT_texture_lod_bias GL_ARB_half_float_pixel GL_EXT_blend_minmax GL_A
RB_texture_query_lod GL_KHR_robust_buffer_access_behavior GL_ARB_shader_ballot GL_ARB_depth_buffer_float GL_ARB_timer_query GL_EXT_point_parameters GL_ARB_tex
ture_rgb10_a2ui GL_ARB_framebuffer_sRGB GL_EXT_texture_edge_clamp GL_ATI_texture_env_combine3 GL_KHR_no_error GL_ARB_transform_feedback_overflow_query GL_ARB_
clear_buffer_object GL_OES_read_format GL_ARB_shader_group_vote GL_ARB_texture_stencil8 GL_ARB_texture_barrier GL_ARB_shader_clock GL_EXT_secondary_color GL_A
RB_robustness GL_ARB_copy_buffer GL_EXT_texture_swizzle GL_APPLE_object_purgeable GL_ARB_texture_mirrored_repeat GL_MESA_shader_integer_functions GL_SGIS_text
ure_edge_clamp GL_ATI_separate_stencil GL_ARB_texture_env_combine GL_EXT_framebuffer_blit GL_EXT_framebuffer_object GL_ARB_fragment_coord_conventions GL_ARB_t
exture_mirror_clamp_to_edge GL_ARB_multitexture GL_ARB_seamless_cubemap_per_texture GL_ARB_texture_storage GL_ARB_copy_image GL_EXT_texture_array GL_ARB_expli
cit_attrib_location GL_EXT_texture GL_ARB_blend_func_extended GL_EXT_pixel_buffer_object GL_ARB_draw_buffers GL_ARB_fragment_program_shadow GL_KHR_texture_com
pression_astc_sliced_3d GL_ARB_invalidate_subdata GL_EXT_texture_shared_exponent GL_ARB_texture_swizzle                                                      
qt.scenegraph.general: Max Texture Size: 16384
qt.scenegraph.general: Debug context:    false
```

I am also running Gnome 3. Do you happen to have a DISPLAY variable set when launching?
