From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: build with gcc6
Date: Thu, 08 Mar 2018 22:05:07 +0000
Message-ID: <36515.c371640489@nixpkgs.nixlore.dev>
In-Reply-To: <36515@nixpkgs.nixlore.dev>
References: <36515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36515#issuecomment-371640489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36515&attempt_id=bdbd5d0d-4817-46d3-9084-f60859d02a55)

Partial log (click to expand)
```
  ACTION Generating icuuc shim headers _private_tmp_nix_build_v8_5_4_232_drv_0_source_third_party_icu_icu_gyp_icuuc_target_generate_icuuc_shim_headers.intermediate
  TOUCH /private/tmp/nix-build-v8-5.4.232.drv-0/source/out/Release/obj.target/third_party/icu/icuuc.stamp
  CXX(target) /private/tmp/nix-build-v8-5.4.232.drv-0/source/out/Release/obj.target/v8_libbase/src/base/accounting-allocator.o
g++: error: unrecognized command line option '-Wshorten-64-to-32'
g++: error: unrecognized command line option '-stdlib=libc++'
make: *** [src/v8_libbase.target.mk:198: /private/tmp/nix-build-v8-5.4.232.drv-0/source/out/Release/obj.target/v8_libbase/src/base/accounting-allocator.o] Error 1
rm _private_tmp_nix_build_v8_5_4_232_drv_0_source_third_party_icu_icu_gyp_icuuc_target_generate_icuuc_shim_headers.intermediate _private_tmp_nix_build_v8_5_4_232_drv_0_source_third_party_icu_icu_gyp_icui18n_target_generate_icui18n_shim_headers.intermediate
make: Leaving directory '/private/tmp/nix-build-v8-5.4.232.drv-0/source/out'
builder for '/nix/store/ac518bv50r1jxyhil70pk5z8argk1ci4-v8-5.4.232.drv' failed with exit code 2
error: build of '/nix/store/ac518bv50r1jxyhil70pk5z8argk1ci4-v8-5.4.232.drv' failed
```
