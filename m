From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium does not build on unstable-small
Date: Fri, 16 Oct 2015 20:47:38 +0000
Message-ID: <10425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10425
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ninja: Entering directory `out/Release'
[1/3] CC obj/sandbox/linux/suid/chrome_sandbox.sandbox.o
[2/3] CC obj/sandbox/linux/suid/chrome_sandbox.process_util_linux.o
[3/3] LINK chrome_sandbox
ninja: Entering directory`out/Release'
[1/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_ListCtrl.o
[2/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Note.o
[3/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_ScrollBar.o
[4/17683] ACTION Generating resources from base/net_resources.grd
[5/17683] STAMP obj/net/net_resources.actions_rules_copies.stamp
[6/17683] ACTION Generating resources from app/generated_resources.grd
[7/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_FontMap.o
[8/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_IconList.o
[9/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Label.o
[10/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_ListBox.o
[11/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_EditCtrl.o
[12/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Button.o
[13/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Caret.o
[14/17683] ACTION Generating resources from resources/components_resources.grd
[15/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Edit.o
[16/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_ComboBox.o
[17/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Icon.o
[18/17683] ACTION Generating resources from resources/components_scaled_resources.grd
[19/17683] STAMP obj/components/components_resources.actions_rules_copies.stamp
[20/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Signature.o
[21/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_SpecialButton.o
[22/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Utils.o
[23/17683] CXX obj/third_party/pdfium/fpdfsdk/src/pdfwindow/pdfwindow.PWL_Wnd.o
[24/17683] AR obj/third_party/pdfium/libpdfwindow.a
[25/17683] CXX obj/third_party/pdfium/third_party/bigint/bigint.BigInteger.o
[26/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.tracked_preferences_migration.o
[27/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.tracked_split_preference.o
[28/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.tracked_atomic_preference.o
[29/17683] CXX obj/components/signin/core/common/signin_core_common.signin_pref_names.o
[30/17683] CXX obj/components/signin/core/common/signin_core_common.signin_switches.o
[31/17683] CXX obj/third_party/pdfium/third_party/bigint/bigint.BigUnsignedInABase.o
[32/17683] CXX obj/third_party/pdfium/third_party/bigint/bigint.BigUnsigned.o
[33/17683] CXX obj/third_party/pdfium/third_party/bigint/bigint.BigIntegerUtils.o
[34/17683] ACTION Generating resources from app/resources/locale_settings.grd
[35/17683] ACTION Generating resources from app/chromium_strings.grd
[36/17683] ACTION Generating resources from app/google_chrome_strings.grd
[37/17683] STAMP obj/chrome/chrome_strings.actions_rules_copies.stamp
[38/17683] CXX obj/components/signin/core/common/signin_core_common.profile_management_switches.o
[39/17683] AR obj/components/libsignin_core_common.a
[40/17683] AR obj/third_party/pdfium/third_party/libbigint.a
[41/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.pi.o
[42/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.raw.o
[43/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.t1.o
[44/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.t2.o
[45/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.tcd.o
[46/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.tgt.o
[47/17683] CXX obj/third_party/webrtc/common_audio/common_audio_sse2.fir_filter_sse.o
[48/17683] CXX obj/third_party/webrtc/common_audio/resampler/common_audio_sse2.sinc_resampler_sse.o
[49/17683] AR obj/third_party/webrtc/common_audio/libcommon_audio_sse2.a
[50/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.image.o
[51/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.invert.o
[52/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.device_id_stub.o
[53/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.segregated_pref_store.o
[54/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.tracked_preference_helper.o
[55/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.pref_hash_filter.o
[56/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.dictionary_hash_store_contents.o
[57/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.interceptable_pref_filter.o
[58/17683] ACTION Generating aggregate generated core V8 bindings files
[59/17683] STAMP obj/third_party/WebKit/Source/bindings/core/v8/bindings_core_v8_generated_aggregate.actions_rules_copies.stamp
[60/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.pref_hash_store_impl.o
[61/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.pref_names.o
[62/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.pref_service_hash_store_contents.o
[63/17683] CXX obj/components/user_prefs/tracked/user_prefs_tracked.pref_hash_calculator.o
[64/17683] AR obj/components/libuser_prefs_tracked.a
[65/17683] ACTION Generating resources from ../../chrome/app/address_input_strings.grd
[66/17683] STAMP obj/third_party/libaddressinput/libaddressinput_strings.actions_rules_copies.stamp
[67/17683] CXX obj/components/crash/app/crash_component_lib.crash_reporter_client.o
[68/17683] AR obj/components/libcrash_component_lib.a
[69/17683] CXX obj/third_party/webrtc/webrtc_common.config.o
[70/17683] CXX obj/third_party/webrtc/webrtc_common.common_types.o
[71/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_d2.o
[72/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_def.o
[73/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_ext.o
[74/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_lu.o
[75/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_obj.o
[76/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_r2x.o
[77/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_req.o
[78/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.openjpeg.o
[79/17683] CXX obj/third_party/angle/src/common/angle_common.utilities.o
[80/17683] ACTION Generating resources from ui_strings.grd
[81/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.opj_clock.o
[82/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.cio.o
[83/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.dwt.o
[84/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.event.o
[85/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.j2k.o
[86/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.jp2.o
[87/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.mct.o
[88/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.mqc.o
[89/17683] CC obj/third_party/zlib/zlib_x86_simd.crc_folding.o
[90/17683] CC obj/third_party/zlib/zlib_x86_simd.fill_window_sse.o
[91/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.function_list.o
[92/17683] AR obj/third_party/zlib/libzlib_x86_simd.a
[93/17683] CC obj/third_party/pdfium/third_party/libopenjpeg20/fx_libopenjpeg.bio.o
[94/17683] AR obj/third_party/pdfium/third_party/libfx_libopenjpeg.a
[95/17683] ACTION Generating aggregate generated modules V8 bindings files
[96/17683] STAMP obj/third_party/WebKit/Source/bindings/modules/v8/bindings_modules_v8_generated_aggregate.actions_rules_copies.stamp
[97/17683] ACTION Generating resources from resources/ash_resources.grd
[98/17683] STAMP obj/ash/ash_resources.actions_rules_copies.stamp
[99/17683] CXX obj/third_party/cld_2/src/internal/cld2_static.cldutil_shared.o
[100/17683] AR obj/third_party/webrtc/libwebrtc_common.a
[101/17683] CC obj/third_party/libXNVCtrl/libXNVCtrl.NVCtrl.o
[102/17683] AR obj/third_party/libXNVCtrl/libXNVCtrl.a
[103/17683] CC obj/third_party/boringssl/boringssl.err_data.o
[104/17683] CC obj/third_party/boringssl/src/crypto/aes/boringssl.mode_wrappers.o
[105/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.socket_helper.o
[106/17683] CC obj/third_party/boringssl/src/crypto/aes/boringssl.aes.o
[107/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.fd.o
[108/17683] ACTION Generating version header file: "gen/components/data_reduction_proxy/core/common/version.h"
[109/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_bitstr.o
[110/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_bool.o
[111/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_bytes.o
[112/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_d2i_fp.o
[113/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_dup.o
[114/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_enum.o
[115/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_gentm.o
[116/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_i2d_fp.o
[117/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_int.o
[118/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_mbstr.o
[119/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_object.o
[120/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_octet.o
[121/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_print.o
[122/17683] CC obj/net/third_party/nss/ssl/libssl.sslinfo.o
[123/17683] CC obj/net/third_party/nss/ssl/libssl.sslinit.o
[124/17683] CC obj/net/third_party/nss/ssl/libssl.sslmutex.o
[125/17683] CC obj/net/third_party/nss/ssl/libssl.sslnonce.o
[126/17683] CC obj/net/third_party/nss/ssl/libssl.sslplatf.o
[127/17683] CC obj/net/third_party/nss/ssl/libssl.sslreveal.o
[128/17683] CC obj/net/third_party/nss/ssl/libssl.sslsecur.o
[129/17683] CC obj/net/third_party/nss/ssl/libssl.sslsnce.o
[130/17683] CC obj/net/third_party/nss/ssl/libssl.sslsock.o
[131/17683] CC obj/net/third_party/nss/ssl/libssl.ssltrace.o
[132/17683] CC obj/net/third_party/nss/ssl/libssl.sslver.o
[133/17683] CC obj/net/third_party/nss/ssl/libssl.unix_err.o
[134/17683] CXX obj/third_party/pdfium/core/src/fpdftext/fpdftext.fpdf_text_int.o
[135/17683] CXX obj/third_party/pdfium/core/src/fpdftext/fpdftext.unicodenormalization.o
[136/17683] CXX obj/third_party/pdfium/core/src/fpdftext/fpdftext.fpdf_text.o
[137/17683] CXX obj/third_party/pdfium/core/src/fpdftext/fpdftext.fpdf_text_search.o
[138/17683] CXX obj/third_party/libyuv/source/libyuv.convert_argb.o
[139/17683] CXX obj/third_party/libyuv/source/libyuv.convert_from.o
[140/17683] CXX obj/third_party/libyuv/source/libyuv.cpu_id.o
[141/17683] CXX obj/third_party/libyuv/source/libyuv.convert_from_argb.o
[142/17683] CXX obj/third_party/libyuv/source/libyuv.rotate_mips.o
[143/17683] CXX obj/third_party/libyuv/source/libyuv.compare.o
[144/17683] CXX obj/third_party/libyuv/source/libyuv.compare_gcc.o
[145/17683] CXX obj/third_party/libyuv/source/libyuv.convert.o
[146/17683] CXX obj/third_party/libyuv/source/libyuv.compare_common.o
[147/17683] CXX obj/third_party/libyuv/source/libyuv.convert_jpeg.o
[148/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_PushButton.o
[149/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_ListBox.o
[150/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_Notify.o
[151/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_RadioButton.o
[152/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_TextField.o
[153/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_Utils.o
[154/17683] CXX obj/third_party/pdfium/fpdfsdk/src/fxedit/fxedit.fxet_ap.o
[155/17683] CXX obj/third_party/pdfium/fpdfsdk/src/fxedit/fxedit.fxet_edit.o
[156/17683] CXX obj/third_party/pdfium/fpdfsdk/src/fxedit/fxedit.fxet_list.o
[157/17683] CXX obj/third_party/pdfium/fpdfsdk/src/fxedit/fxedit.fxet_module.o
[158/17683] ACTION make_platform_generated: ColorData_6665ca680ea537595806bcff3cfeb9ab
[159/17683] CXX obj/third_party/modp_b64/modp_b64.modp_b64.o
[160/17683] CXX obj/third_party/libyuv/source/libyuv.convert_to_argb.o
[161/17683] CXX obj/third_party/libyuv/source/libyuv.convert_to_i420.o
[162/17683] CXX obj/third_party/libyuv/source/libyuv.rotate.o
[163/17683] CXX obj/third_party/libyuv/source/libyuv.mjpeg_decoder.o
[164/17683] CXX obj/third_party/libyuv/source/libyuv.mjpeg_validate.o
[165/17683] CXX obj/third_party/libyuv/source/libyuv.planar_functions.o
[166/17683] CXX obj/third_party/libyuv/source/libyuv.rotate_any.o
[167/17683] CXX obj/third_party/libyuv/source/libyuv.rotate_argb.o
[168/17683] CXX obj/third_party/libyuv/source/libyuv.row_any.o
[169/17683] CXX obj/third_party/libyuv/source/libyuv.rotate_common.o
[170/17683] CXX obj/third_party/libyuv/source/libyuv.rotate_gcc.o
[171/17683] CXX obj/third_party/libyuv/source/libyuv.row_mips.o
[172/17683] CXX obj/third_party/libyuv/source/libyuv.row_common.o
[173/17683] CXX obj/third_party/libyuv/source/libyuv.row_gcc.o
[174/17683] CXX obj/third_party/libyuv/source/libyuv.scale.o
[175/17683] CXX obj/third_party/libyuv/source/libyuv.scale_argb.o
[176/17683] CXX obj/third_party/libyuv/source/libyuv.scale_any.o
[177/17683] CXX obj/third_party/libyuv/source/libyuv.scale_common.o
[178/17683] CXX obj/third_party/libyuv/source/libyuv.scale_mips.o
[179/17683] CXX obj/third_party/libyuv/source/libyuv.scale_gcc.o
[180/17683] CXX obj/third_party/libyuv/source/libyuv.video_common.o
[181/17683] ACTION make_platform_generated: RuntimeEnabledFeatures_6665ca680ea537595806bcff3cfeb9ab
[182/17683] CXX obj/third_party/pdfium/fpdfsdk/src/fxedit/fxedit.fxet_pageobjs.o
[183/17683] AR obj/third_party/pdfium/libfxedit.a
[184/17683] AR libyuv.a
[185/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_strnid.o
[186/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_time.o
[187/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_type.o
[188/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_utctm.o
[189/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.a_utf8.o
[190/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.asn1_lib.o
[191/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.asn1_par.o
[192/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.asn_pack.o
[193/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.bio_asn1.o
[194/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.bio_ndef.o
[195/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.f_enum.o
[196/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.f_int.o
[197/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.f_string.o
[198/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.t_bitst.o
[199/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.t_pkey.o
[200/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.tasn_dec.o
[201/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.tasn_enc.o
[202/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.tasn_fre.o
[203/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.tasn_new.o
[204/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.tasn_prn.o
[205/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.tasn_typ.o
[206/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.tasn_utl.o
[207/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.x_bignum.o
[208/17683] CC obj/third_party/boringssl/src/crypto/asn1/boringssl.x_long.o
[209/17683] CC obj/third_party/boringssl/src/crypto/base64/boringssl.base64.o
[210/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.bio.o
[211/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.bio_mem.o
[212/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.buffer.o
[213/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.connect.o
[214/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.cmp.o
[215/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.file.o
[216/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.hexdump.o
[217/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.pair.o
[218/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.printf.o
[219/17683] CC obj/third_party/boringssl/src/crypto/bio/boringssl.socket.o
[220/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.add.o
[221/17683] CC obj/third_party/boringssl/src/crypto/bn/asm/boringssl.x86_64-gcc.o
[222/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.bn.o
[223/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.ctx.o
[224/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.bn_asn1.o
[225/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.mul.o
[226/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.convert.o
[227/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.div.o
[228/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.exponentiation.o
[229/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.gcd.o
[230/17683] CC obj/third_party/boringssl/src/crypto/chacha/boringssl.chacha_generic.o
[231/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.generic.o
[232/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.kronecker.o
[233/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.montgomery.o
[234/17683] CC obj/third_party/boringssl/src/crypto/boringssl.crypto.o
[235/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.prime.o
[236/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.random.o
[237/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.rsaz_exp.o
[238/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.shift.o
[239/17683] CC obj/third_party/boringssl/src/crypto/bn/boringssl.sqrt.o
[240/17683] CC obj/third_party/boringssl/src/crypto/buf/boringssl.buf.o
[241/17683] CC obj/third_party/boringssl/src/crypto/bytestring/boringssl.ber.o
[242/17683] CC obj/third_party/boringssl/src/crypto/bytestring/boringssl.cbb.o
[243/17683] CC obj/third_party/boringssl/src/crypto/bytestring/boringssl.cbs.o
[244/17683] CC obj/third_party/boringssl/src/crypto/chacha/boringssl.chacha_vec.o
[245/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.derive_key.o
[246/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.aead.o
[247/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.cipher.o
[248/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.e_chacha20poly1305.o
[249/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.e_aes.o
[250/17683] CC obj/third_party/boringssl/src/crypto/boringssl.directory_posix.o
[251/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.e_des.o
[252/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.e_null.o
[253/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.e_rc2.o
[254/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.e_rc4.o
[255/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.e_ssl3.o
[256/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.e_tls.o
[257/17683] CC obj/third_party/boringssl/src/crypto/cipher/boringssl.tls_cbc.o
[258/17683] CC obj/third_party/boringssl/src/crypto/cmac/boringssl.cmac.o
[259/17683] CC obj/third_party/boringssl/src/crypto/conf/boringssl.conf.o
[260/17683] CC obj/third_party/boringssl/src/crypto/boringssl.cpu-arm.o
[261/17683] CC obj/third_party/boringssl/src/crypto/boringssl.cpu-intel.o
[262/17683] CC obj/third_party/boringssl/src/crypto/dh/boringssl.dh.o
[263/17683] CC obj/third_party/boringssl/src/crypto/des/boringssl.des.o
[264/17683] CC obj/third_party/boringssl/src/crypto/dh/boringssl.check.o
[265/17683] CC obj/third_party/boringssl/src/crypto/poly1305/boringssl.poly1305.o
[266/17683] CC obj/third_party/boringssl/src/crypto/dh/boringssl.dh_asn1.o
[267/17683] CC obj/third_party/boringssl/src/crypto/dh/boringssl.dh_impl.o
[268/17683] CC obj/third_party/boringssl/src/crypto/dh/boringssl.params.o
[269/17683] CC obj/third_party/boringssl/src/crypto/digest/boringssl.digest.o
[270/17683] CC obj/third_party/boringssl/src/crypto/digest/boringssl.digests.o
[271/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.ec.o
[272/17683] CC obj/third_party/boringssl/src/crypto/boringssl.directory_win.o
[273/17683] CC obj/third_party/boringssl/src/crypto/dsa/boringssl.dsa.o
[274/17683] CC obj/third_party/boringssl/src/crypto/dsa/boringssl.dsa_asn1.o
[275/17683] CC obj/third_party/boringssl/src/crypto/dsa/boringssl.dsa_impl.o
[276/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.ec_montgomery.o
[277/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.ec_asn1.o
[278/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.ec_key.o
[279/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.oct.o
[280/17683] CC obj/third_party/boringssl/src/crypto/ecdsa/boringssl.ecdsa_asn1.o
[281/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.p256-64.o
[282/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.simple.o
[283/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.util-64.o
[284/17683] CC obj/third_party/boringssl/src/crypto/ec/boringssl.wnaf.o
[285/17683] CC obj/third_party/boringssl/src/crypto/ecdh/boringssl.ecdh.o
[286/17683] CC obj/third_party/boringssl/src/crypto/ecdsa/boringssl.ecdsa.o
[287/17683] CC obj/third_party/boringssl/src/crypto/boringssl.mem.o
[288/17683] CC obj/third_party/boringssl/src/crypto/engine/boringssl.engine.o
[289/17683] CC obj/third_party/boringssl/src/crypto/err/boringssl.err.o
[290/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.algorithm.o
[291/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.digestsign.o
[292/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.evp.o
[293/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.evp_asn1.o
[294/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.evp_ctx.o
[295/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.p_dsa_asn1.o
[296/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.p_ec.o
[297/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.p_ec_asn1.o
[298/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.p_rsa.o
[299/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.p_rsa_asn1.o
[300/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.pbkdf.o
[301/17683] CC obj/third_party/boringssl/src/crypto/evp/boringssl.sign.o
[302/17683] CC obj/third_party/boringssl/src/crypto/boringssl.ex_data.o
[303/17683] CC obj/third_party/boringssl/src/crypto/hkdf/boringssl.hkdf.o
[304/17683] CC obj/third_party/boringssl/src/crypto/hmac/boringssl.hmac.o
[305/17683] CC obj/third_party/boringssl/src/crypto/lhash/boringssl.lhash.o
[306/17683] CC obj/third_party/boringssl/src/crypto/md4/boringssl.md4.o
[307/17683] CC obj/third_party/boringssl/src/crypto/md5/boringssl.md5.o
[308/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.pcy_cache.o
[309/17683] CC obj/third_party/boringssl/src/crypto/modes/boringssl.cbc.o
[310/17683] CC obj/third_party/boringssl/src/crypto/modes/boringssl.cfb.o
[311/17683] CC obj/third_party/boringssl/src/crypto/modes/boringssl.ctr.o
[312/17683] CC obj/third_party/boringssl/src/crypto/modes/boringssl.gcm.o
[313/17683] CC obj/third_party/boringssl/src/crypto/modes/boringssl.ofb.o
[314/17683] CC obj/third_party/boringssl/src/crypto/obj/boringssl.obj.o
[315/17683] CC obj/third_party/boringssl/src/crypto/obj/boringssl.obj_xref.o
[316/17683] CC obj/third_party/boringssl/src/crypto/pem/boringssl.pem_all.o
[317/17683] CC obj/third_party/boringssl/src/crypto/pem/boringssl.pem_info.o
[318/17683] CC obj/third_party/boringssl/src/crypto/pem/boringssl.pem_lib.o
[319/17683] CC obj/third_party/boringssl/src/crypto/pem/boringssl.pem_oth.o
[320/17683] CC obj/third_party/boringssl/src/crypto/pem/boringssl.pem_pk8.o
[321/17683] CC obj/third_party/boringssl/src/crypto/pem/boringssl.pem_pkey.o
[322/17683] CC obj/third_party/boringssl/src/crypto/pem/boringssl.pem_x509.o
[323/17683] CC obj/third_party/boringssl/src/crypto/pem/boringssl.pem_xaux.o
[324/17683] CC obj/third_party/boringssl/src/crypto/pkcs8/boringssl.p5_pbe.o
[325/17683] CC obj/third_party/boringssl/src/crypto/pkcs8/boringssl.p5_pbev2.o
[326/17683] CC obj/third_party/boringssl/src/crypto/pkcs8/boringssl.p8_pkey.o
[327/17683] CC obj/third_party/boringssl/src/crypto/pkcs8/boringssl.pkcs8.o
[328/17683] CC obj/third_party/boringssl/src/crypto/poly1305/boringssl.poly1305_arm.o
[329/17683] CC obj/third_party/boringssl/src/crypto/poly1305/boringssl.poly1305_vec.o
[330/17683] CC obj/third_party/boringssl/src/crypto/boringssl.thread.o
[331/17683] CC obj/third_party/boringssl/src/crypto/rand/boringssl.hwrand.o
[332/17683] CC obj/third_party/boringssl/src/crypto/rand/boringssl.rand.o
[333/17683] CC obj/third_party/boringssl/src/crypto/rand/boringssl.urandom.o
[334/17683] CC obj/third_party/boringssl/src/crypto/rand/boringssl.windows.o
[335/17683] CC obj/third_party/boringssl/src/crypto/rc4/boringssl.rc4.o
[336/17683] CC obj/third_party/boringssl/src/crypto/boringssl.refcount_c11.o
[337/17683] CC obj/third_party/boringssl/src/crypto/boringssl.refcount_lock.o
[338/17683] CC obj/third_party/boringssl/src/crypto/rsa/boringssl.blinding.o
[339/17683] CC obj/third_party/boringssl/src/crypto/rsa/boringssl.padding.o
[340/17683] CC obj/third_party/boringssl/src/crypto/rsa/boringssl.rsa.o
[341/17683] CC obj/third_party/boringssl/src/crypto/rsa/boringssl.rsa_asn1.o
[342/17683] CC obj/third_party/boringssl/src/crypto/rsa/boringssl.rsa_impl.o
[343/17683] CC obj/third_party/boringssl/src/crypto/sha/boringssl.sha1.o
[344/17683] CC obj/third_party/boringssl/src/crypto/sha/boringssl.sha256.o
[345/17683] CC obj/third_party/boringssl/src/crypto/sha/boringssl.sha512.o
[346/17683] CC obj/third_party/boringssl/src/crypto/stack/boringssl.stack.o
[347/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_akeya.o
[348/17683] CC obj/third_party/boringssl/src/crypto/boringssl.thread_none.o
[349/17683] CC obj/third_party/boringssl/src/crypto/boringssl.thread_pthread.o
[350/17683] CC obj/third_party/boringssl/src/crypto/boringssl.thread_win.o
[351/17683] CC obj/third_party/boringssl/src/crypto/boringssl.time_support.o
[352/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.a_digest.o
[353/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.a_sign.o
[354/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.a_strex.o
[355/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.a_verify.o
[356/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.asn1_gen.o
[357/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.by_dir.o
[358/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.by_file.o
[359/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.i2d_pr.o
[360/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.pkcs7.o
[361/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.t_crl.o
[362/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.t_req.o
[363/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.t_x509.o
[364/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.t_x509a.o
[365/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509.o
[366/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_att.o
[367/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_cmp.o
[368/17683] ACTION Generating libpci library loader
[369/17683] STAMP obj/build/linux/libpci.actions_rules_copies.stamp
[370/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_set.o
[371/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_trs.o
[372/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_txt.o
[373/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_v3.o
[374/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_vfy.o
[375/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509_vpm.o
[376/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509cset.o
[377/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509name.o
[378/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509rset.o
[379/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509spki.o
[380/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x509type.o
[381/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_algor.o
[382/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_all.o
[383/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_attrib.o
[384/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_crl.o
[385/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_exten.o
[386/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_info.o
[387/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_name.o
[388/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_pkey.o
[389/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_pubkey.o
[390/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_req.o
[391/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_sig.o
[392/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_spki.o
[393/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_val.o
[394/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_x509.o
[395/17683] CC obj/third_party/boringssl/src/crypto/x509/boringssl.x_x509a.o
[396/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.pcy_data.o
[397/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.pcy_node.o
[398/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.pcy_lib.o
[399/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.pcy_map.o
[400/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.pcy_tree.o
[401/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_bcons.o
[402/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_akey.o
[403/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_cpols.o
[404/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_alt.o
[405/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_bitst.o
[406/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_ncons.o
[407/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_conf.o
[408/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_extku.o
[409/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_crld.o
[410/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_enum.o
[411/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_pmaps.o
[412/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_genn.o
[413/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_ia5.o
[414/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_info.o
[415/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_int.o
[416/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_lib.o
[417/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_pcons.o
[418/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_pci.o
[419/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_pcia.o
[420/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_sxnet.o
[421/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_pku.o
[422/17683] CC obj/third_party/boringssl/src/ssl/boringssl.s3_both.o
[423/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_prn.o
[424/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_purp.o
[425/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_skey.o
[426/17683] CC obj/third_party/boringssl/src/ssl/boringssl.d1_both.o
[427/17683] CC obj/third_party/boringssl/src/crypto/x509v3/boringssl.v3_utl.o
[428/17683] CC obj/third_party/boringssl/src/ssl/boringssl.custom_extensions.o
[429/17683] CC obj/third_party/boringssl/src/ssl/boringssl.d1_clnt.o
[430/17683] CC obj/third_party/boringssl/src/ssl/boringssl.d1_lib.o
[431/17683] CC obj/third_party/boringssl/src/ssl/boringssl.d1_meth.o
[432/17683] CC obj/third_party/boringssl/src/ssl/boringssl.d1_pkt.o
[433/17683] CC obj/third_party/boringssl/src/ssl/boringssl.d1_srtp.o
[434/17683] CC obj/third_party/boringssl/src/ssl/boringssl.d1_srvr.o
[435/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_algs.o
[436/17683] CC obj/third_party/boringssl/src/ssl/pqueue/boringssl.pqueue.o
[437/17683] CC obj/third_party/boringssl/src/ssl/boringssl.s3_clnt.o
[438/17683] CC obj/third_party/boringssl/src/ssl/boringssl.s3_enc.o
[439/17683] CC obj/third_party/boringssl/src/ssl/boringssl.s3_lib.o
[440/17683] CC obj/third_party/boringssl/src/ssl/boringssl.s3_meth.o
[441/17683] CC obj/third_party/boringssl/src/ssl/boringssl.s3_pkt.o
[442/17683] CC obj/third_party/boringssl/src/ssl/boringssl.s3_srvr.o
[443/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_lib.o
[444/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_aead_ctx.o
[445/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_asn1.o
[446/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_cert.o
[447/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/aes/boringssl.aes-x86_64.o
[448/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_cipher.o
[449/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_rsa.o
[450/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_sess.o
[451/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_stat.o
[452/17683] CC obj/third_party/boringssl/src/ssl/boringssl.ssl_txt.o
[453/17683] CC obj/third_party/boringssl/src/ssl/boringssl.t1_enc.o
[454/17683] CC obj/third_party/boringssl/src/ssl/boringssl.t1_lib.o
[455/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/aes/boringssl.aesni-x86_64.o
[456/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/aes/boringssl.bsaes-x86_64.o
[457/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/aes/boringssl.vpaes-x86_64.o
[458/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/bn/boringssl.rsaz-x86_64.o
[459/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/bn/boringssl.rsaz-avx2.o
[460/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/bn/boringssl.x86_64-mont.o
[461/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/bn/boringssl.x86_64-mont5.o
[462/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/md5/boringssl.md5-x86_64.o
[463/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/modes/boringssl.aesni-gcm-x86_64.o
[464/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/modes/boringssl.ghash-x86_64.o
[465/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/rand/boringssl.rdrand-x86_64.o
[466/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/rc4/boringssl.rc4-md5-x86_64.o
[467/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/rc4/boringssl.rc4-x86_64.o
[468/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/sha/boringssl.sha1-x86_64.o
[469/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/sha/boringssl.sha256-x86_64.o
[470/17683] CC obj/third_party/boringssl/linux-x86_64/crypto/sha/boringssl.sha512-x86_64.o
[471/17683] ACTION Generating policy source
[472/17683] STAMP obj/components/cloud_policy_code_generate.actions_rules_copies.stamp
[473/17683] RULE Generating C++ static initializers from prepopulated_engines.json
[474/17683] STAMP obj/components/search_engines/prepopulated_engines.actions_rules_copies.stamp
[475/17683] CC obj/third_party/webrtc/modules/audio_processing/aec/audio_processing_sse2.aec_core_sse2.o
[476/17683] CC obj/third_party/webrtc/modules/audio_processing/aec/audio_processing_sse2.aec_rdft_sse2.o
[477/17683] AR obj/third_party/webrtc/modules/libaudio_processing_sse2.a
[478/17683] ACTION Caching PLY lex & yacc lex/parse tables
[479/17683] CXX obj/third_party/pdfium/core/src/fdrm/crypto/fdrm.fx_crypt.o
[480/17683] CXX obj/third_party/pdfium/core/src/fdrm/crypto/fdrm.fx_crypt_aes.o
[481/17683] CXX obj/components/search_engines/gen/components/search_engines/prepopulated_engines.prepopulated_engines.o
[482/17683] AR obj/components/search_engines/libprepopulated_engines.a
[483/17683] AR obj/third_party/boringssl/libboringssl.a
[484/17683] STAMP obj/third_party/WebKit/Source/bindings/scripts/cached_lex_yacc_tables.actions_rules_copies.stamp
[485/17683] CXX obj/third_party/pdfium/core/src/fdrm/crypto/fdrm.fx_crypt_sha.o
[486/17683] AR obj/third_party/pdfium/libfdrm.a
[487/17683] CC obj/net/third_party/nss/ssl/libssl.prelib.o
[488/17683] CC obj/net/third_party/nss/ssl/libssl.ssl3con.o
[489/17683] CC obj/net/third_party/nss/ssl/libssl.ssl3ecc.o
[490/17683] CC obj/net/third_party/nss/ssl/libssl.ssl3ext.o
[491/17683] CC obj/net/third_party/nss/ssl/libssl.ssl3gthr.o
[492/17683] CC obj/net/third_party/nss/ssl/libssl.sslauth.o
[493/17683] CC obj/net/third_party/nss/ssl/libssl.sslcon.o
[494/17683] CC obj/net/third_party/nss/ssl/libssl.ssldef.o
[495/17683] CC obj/net/third_party/nss/ssl/libssl.sslenum.o
[496/17683] CC obj/net/third_party/nss/ssl/libssl.sslerr.o
[497/17683] CC obj/net/third_party/nss/ssl/libssl.sslerrstrs.o
[498/17683] CC obj/net/third_party/nss/ssl/libssl.sslgathr.o
[499/17683] CXX obj/third_party/pdfium/core/src/fpdftext/fpdftext.unicodenormalizationdata.o
[500/17683] AR obj/third_party/pdfium/libfpdftext.a
[501/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_CheckBox.o
[502/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_ComboBox.o
[503/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_FormFiller.o
[504/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_IFormFiller.o
[505/17683] CXX obj/third_party/pdfium/fpdfsdk/src/formfiller/formfiller.FFL_CBA_Fontmap.o
[506/17683] AR obj/third_party/pdfium/libformfiller.a
[507/17683] CC obj/net/third_party/nss/ssl/libssl.authcert.o
[508/17683] CC obj/net/third_party/nss/ssl/libssl.derive.o
[509/17683] CC obj/net/third_party/nss/ssl/libssl.cmpcert.o
[510/17683] CC obj/net/third_party/nss/ssl/bodge/libssl.secitem_array.o
[511/17683] CC obj/net/third_party/nss/ssl/libssl.dtlscon.o
[512/17683] AR obj/net/third_party/nss/libcrssl.a
[513/17683] ACTION make_platform_generated: FontFamilyNames_6665ca680ea537595806bcff3cfeb9ab
[514/17683] STAMP obj/third_party/WebKit/Source/platform/make_platform_generated.actions_rules_copies.stamp
[515/17683] AR obj/third_party/modp_b64/libmodp_b64.a
[516/17683] RULE net_derived_sources: dafsa_e756cc91bcd4a8db238e4c25f7324008 base/registry_controlled_domains/effective_tld_names.gperf
[517/17683] ACTION modules_event_generated: event_interfaces_6887b6b8d4891cf61a086c2021b1aced
[518/17683] CXX obj/base/allocator/allocator_extension_thunks.allocator_extension_thunks.o
[519/17683] ACTION modules_event_generated: EventModulesFactory_6887b6b8d4891cf61a086c2021b1aced
[520/17683] ACTION modules_event_generated: EventModulesNames_6887b6b8d4891cf61a086c2021b1aced
[521/17683] ACTION modules_event_generated: EventTargetModulesNames_6887b6b8d4891cf61a086c2021b1aced
[522/17683] STAMP obj/third_party/WebKit/Source/bindings/modules/modules_event_generated.actions_rules_copies.stamp
[523/17683] AR obj/base/allocator/liballocator_extension_thunks.a
[524/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_avx2.fwd_txfm_avx2.o
[525/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_avx2.loopfilter_avx2.o
[526/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_avx2.variance_avx2.o
[527/17683] CC obj/third_party/libvpx/source/libvpx/vp9/encoder/x86/libvpx_intrinsics_avx2.vp9_error_intrin_avx2.o
[528/17683] ACTION Generating resources from blink_image_resources.grd
[529/17683] STAMP obj/third_party/WebKit/public/blink_image_resources.actions_rules_copies.stamp
[530/17683] RULE net_derived_sources: dafsa_e756cc91bcd4a8db238e4c25f7324008 base/registry_controlled_domains/effective_tld_names_unittest6.gperf
[531/17683] ACTION Generating resources from blink_resources.grd
[532/17683] STAMP obj/third_party/WebKit/public/blink_resources.actions_rules_copies.stamp
[533/17683] RULE net_derived_sources: dafsa_e756cc91bcd4a8db238e4c25f7324008 base/registry_controlled_domains/effective_tld_names_unittest2.gperf
[534/17683] RULE net_derived_sources: dafsa_e756cc91bcd4a8db238e4c25f7324008 base/registry_controlled_domains/effective_tld_names_unittest3.gperf
[535/17683] RULE net_derived_sources: dafsa_e756cc91bcd4a8db238e4c25f7324008 base/registry_controlled_domains/effective_tld_names_unittest1.gperf
[536/17683] RULE net_derived_sources: dafsa_e756cc91bcd4a8db238e4c25f7324008 base/registry_controlled_domains/effective_tld_names_unittest4.gperf
[537/17683] RULE net_derived_sources: dafsa_e756cc91bcd4a8db238e4c25f7324008 base/registry_controlled_domains/effective_tld_names_unittest5.gperf
[538/17683] STAMP obj/net/net_derived_sources.actions_rules_copies.stamp
[539/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_avx2.sad4d_avx2.o
[540/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_avx2.sad_avx2.o
[541/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_avx2.variance_impl_avx2.o
[542/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_avx2.vpx_subpixel_8t_intrin_avx2.o
[543/17683] ACTION Generating resources from components_strings.grd
[544/17683] STAMP obj/components/components_strings.actions_rules_copies.stamp
[545/17683] RULE Generating C++ static initializers from ../../../testing/variations/fieldtrial_testing_config_linux.json
[546/17683] STAMP obj/chrome/common/variations/fieldtrial_testing_config.actions_rules_copies.stamp
[547/17683] ACTION Generating about:credits
[548/17683] CXX obj/base/third_party/symbolize/symbolize.demangle.o
[549/17683] CXX obj/base/third_party/symbolize/symbolize.symbolize.o
[550/17683] AR obj/base/libsymbolize.a
[551/17683] CXX obj/chrome/common/variations/gen/chrome/common/variations/fieldtrial_testing_config.fieldtrial_testing_config.o
[552/17683] AR obj/chrome/common/variations/libfieldtrial_testing_config.a
[553/17683] ACTION devtools_extension_api: devtools_extension_api_490e092cc9abfed91818c31ae696be16
[554/17683] AR obj/third_party/libvpx/libvpx_intrinsics_avx2.a
[555/17683] CXX obj/base/base_static.base_switches.o
[556/17683] CC obj/third_party/libvpx/source/libvpx/vp8/common/x86/libvpx_intrinsics_sse2.idct_blk_sse2.o
[557/17683] AR obj/base/libbase_static.a
[558/17683] STAMP obj/media/media_asm.assemble.stamp
[559/17683] RULE Compile assembly base/simd/convert_yuv_to_rgb_sse.asm
[560/17683] RULE Compile assembly base/simd/convert_rgb_to_yuv_ssse3.asm
[561/17683] RULE Compile assembly base/simd/scale_yuv_to_rgb_mmx.asm
[562/17683] RULE Compile assembly base/simd/convert_yuva_to_argb_mmx.asm
[563/17683] RULE Compile assembly base/simd/empty_register_state_mmx.asm
[564/17683] RULE Compile assembly base/simd/linear_scale_yuv_to_rgb_mmx.asm
[565/17683] RULE Compile assembly base/simd/linear_scale_yuv_to_rgb_sse.asm
[566/17683] RULE Compile assembly base/simd/scale_yuv_to_rgb_sse.asm
[567/17683] RULE Compile assembly base/simd/linear_scale_yuv_to_rgb_mmx_x64.asm
[568/17683] RULE Compile assembly base/simd/scale_yuv_to_rgb_sse2_x64.asm
[569/17683] STAMP obj/media/media_asm.actions_rules_copies.stamp
[570/17683] AR obj/media/libmedia_asm.a
[571/17683] CC obj/third_party/libvpx/source/libvpx/vp8/common/x86/libvpx_intrinsics_sse2.recon_wrapper_sse2.o
[572/17683] CC obj/third_party/libvpx/source/libvpx/vp8/encoder/x86/libvpx_intrinsics_sse2.denoising_sse2.o
[573/17683] CC obj/third_party/libvpx/source/libvpx/vp8/encoder/x86/libvpx_intrinsics_sse2.vp8_quantize_sse2.o
[574/17683] CC obj/third_party/libvpx/source/libvpx/vp8/encoder/x86/libvpx_intrinsics_sse2.vp8_enc_stubs_sse2.o
[575/17683] CC obj/third_party/libvpx/source/libvpx/vp9/encoder/x86/libvpx_intrinsics_sse2.vp9_dct_sse2.o
[576/17683] CC obj/third_party/libvpx/source/libvpx/vp9/common/x86/libvpx_intrinsics_sse2.vp9_idct_intrin_sse2.o
[577/17683] CC obj/third_party/libvpx/source/libvpx/vp9/encoder/x86/libvpx_intrinsics_sse2.vp9_avg_intrin_sse2.o
[578/17683] CC obj/third_party/libvpx/source/libvpx/vp9/encoder/x86/libvpx_intrinsics_sse2.vp9_denoiser_sse2.o
[579/17683] CC obj/third_party/libvpx/source/libvpx/vp9/encoder/x86/libvpx_intrinsics_sse2.vp9_quantize_sse2.o
[580/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_sse2.fwd_txfm_sse2.o
[581/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_sse2.halfpix_variance_sse2.o
[582/17683] CC obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_sse2.inv_txfm_sse2.o
FAILED: gcc -MMD -MF obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_sse2.inv_txfm_sse2.o.d -DV8_DEPRECATION_WARNINGS -DCLD_VERSION=2 -D_FILE_OFFSET_BITS=64 -DDISABLE_NACL -DCHROMIUM_BUILD -DCR_CLANG_REVISION=245402-1 -DUI_COMPOSITOR_IMAGE_TRANSPORT -DUSE_AURA=1 -DUSE_ASH=1 -DUSE_PANGO=1 -DUSE_CAIRO=1 -DUSE_DEFAULT_RENDER_THEME=1 -DUSE_LIBJPEG_TURBO=1 -DUSE_X11=1 -DUSE_CLIPBOARD_AURAX11=1 -DENABLE_ONE_CLICK_SIGNIN -DENABLE_PRE_SYNC_BACKUP -DENABLE_WEBRTC=1 -DENABLE_MEDIA_ROUTER=1 -DUSE_PROPRIETARY_CODECS -DENABLE_PEPPER_CDMS -DENABLE_CONFIGURATION_POLICY -DENABLE_NOTIFICATIONS -DENABLE_TOPCHROME_MD=1 -DUSE_UDEV -DDONT_EMBED_BUILD_METADATA -DFIELDTRIAL_TESTING_ENABLED -DENABLE_TASK_MANAGER=1 -DENABLE_EXTENSIONS=1 -DENABLE_PLUGINS=1 -DENABLE_SESSION_SERVICE=1 -DENABLE_THEMES=1 -DENABLE_AUTOFILL_DIALOG=1 -DENABLE_BACKGROUND=1 -DENABLE_GOOGLE_NOW=1 -DENABLE_PRINTING=1 -DENABLE_BASIC_PRINTING=1 -DENABLE_PRINT_PREVIEW=1 -DENABLE_SPELLCHECK=1 -DENABLE_CAPTIVE_PORTAL_DETECTION=1 -DENABLE_APP_LIST=1 -DENABLE_SETTINGS_APP=1 -DENABLE_SUPERVISED_USERS=1 -DENABLE_MDNS=1 -DENABLE_SERVICE_DISCOVERY=1 -DV8_USE_EXTERNAL_STARTUP_DATA -DFULL_SAFE_BROWSING -DSAFE_BROWSING_CSD -DSAFE_BROWSING_DB_LOCAL -DSAFE_BROWSING_SERVICE -DUSE_LIBPCI=1 -DUSE_GLIB=1 -DUSE_NSS_CERTS=1 -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -Igen -I../../third_party/libvpx/source/config/linux/x64 -I../../third_party/libvpx/source/libvpx -fno-stack-protector --param=ssp-buffer-size=4  -pthread -fno-strict-aliasing -Wno-unused-parameter -Wno-missing-field-initializers -fvisibility=hidden -pipe -fPIC -Wno-unused-local-typedefs -msse2 -Wno-format -Wno-unused-result -m64 -march=x86-64 -O2 -fno-ident -fdata-sections -ffunction-sections -funwind-tables   -c ../../third_party/libvpx/source/libvpx/vpx_dsp/x86/inv_txfm_sse2.c -o obj/third_party/libvpx/source/libvpx/vpx_dsp/x86/libvpx_intrinsics_sse2.inv_txfm_sse2.o
../../third_party/libvpx/source/libvpx/vpx_dsp/x86/inv_txfm_sse2.c: In function 'vp9_idct32x32_34_add_sse2':
../../third_party/libvpx/source/libvpx/vpx_dsp/x86/inv_txfm_sse2.c:3188:1: internal compiler error: in df_bb_refs_record, at df-scan.c:3635
 }
 ^
Please submit a full bug report,
with preprocessed source if appropriate.
See http://gcc.gnu.org/bugs.html for instructions.
ninja: build stopped: subcommand failed.
builder for ‘/nix/store/qh182r0r9fsjcjr3zrajlmx7wwdnjld3-chromium-46.0.2490.71.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/85i8j43g525g3d2qz54bad695wv3siai-chromium-46.0.2490.71.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/g4sdwgzya1a6zpfz52q7zbzipd546gys-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xd1lakd3pvm3y03310kc8z58akqnrfkz-nixos-system-subi-16.03pre70507.840d548.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xd1lakd3pvm3y03310kc8z58akqnrfkz-nixos-system-subi-16.03pre70507.840d548.drv’ failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10425
