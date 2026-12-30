From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Wed, 30 Dec 2026 12:14:38 +0000
Message-ID: <513841.c8220515640@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#issuecomment-8220515640
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/fgl1j73xljn617527vmq5y7ak4hc4iz9-fastflowlm-1.0.16.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/wjglqrd19grlgfx6r4clpjzyd0yfs5n3-fastflowlm-1.0.16
       Last 25 log lines:
       > searching for dependencies of /nix/store/wjglqrd19grlgfx6r4clpjzyd0yfs5n3-fastflowlm-1.0.16/lib/libqwen3vl_npu.so
       >     libxrt_coreutil.so.2 -> found: /nix/store/pksfvxgqbyi52jyv5kjc6dr1l691asa7-xrt-amdxdna-2.21.75/lib
       >     libstdc++.so.6 -> found: /nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib
       >     libgomp.so.1 -> found: /nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/nahcv2dkwc9b93sbhqifagaqqx0rhqhx-gcc-16.2.0-libgcc/lib
       > setting RPATH to: /nix/store/pksfvxgqbyi52jyv5kjc6dr1l691asa7-xrt-amdxdna-2.21.75/lib:/nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib:/nix/store/nahcv2dkwc9b93sbhqifagaqqx0rhqhx-gcc-16.2.0-libgcc/lib
       > searching for dependencies of /nix/store/wjglqrd19grlgfx6r4clpjzyd0yfs5n3-fastflowlm-1.0.16/lib/libqwen4_moe_npu.so
       >     libxrt_coreutil.so.2 -> found: /nix/store/pksfvxgqbyi52jyv5kjc6dr1l691asa7-xrt-amdxdna-2.21.75/lib
       >     libstdc++.so.6 -> found: /nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib
       >     libgomp.so.1 -> found: /nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/nahcv2dkwc9b93sbhqifagaqqx0rhqhx-gcc-16.2.0-libgcc/lib
       > setting RPATH to: /nix/store/pksfvxgqbyi52jyv5kjc6dr1l691asa7-xrt-amdxdna-2.21.75/lib:/nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib:/nix/store/nahcv2dkwc9b93sbhqifagaqqx0rhqhx-gcc-16.2.0-libgcc/lib
       > searching for dependencies of /nix/store/wjglqrd19grlgfx6r4clpjzyd0yfs5n3-fastflowlm-1.0.16/lib/libwhisper_npu.so
       >     libxrt_coreutil.so.2 -> found: /nix/store/pksfvxgqbyi52jyv5kjc6dr1l691asa7-xrt-amdxdna-2.21.75/lib
       >     libstdc++.so.6 -> found: /nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib
       >     libgomp.so.1 -> found: /nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/nahcv2dkwc9b93sbhqifagaqqx0rhqhx-gcc-16.2.0-libgcc/lib
       > setting RPATH to: /nix/store/pksfvxgqbyi52jyv5kjc6dr1l691asa7-xrt-amdxdna-2.21.75/lib:/nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib:/nix/store/nahcv2dkwc9b93sbhqifagaqqx0rhqhx-gcc-16.2.0-libgcc/lib
       > auto-patchelf: 0 dependencies could not be satisfied
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 1.0.16 in the output of the command /nix/store/wjglqrd19grlgfx6r4clpjzyd0yfs5n3-fastflowlm-1.0.16/bin/flm --version
       >
       > Did not find version 1.0.16 in the output of the command /nix/store/wjglqrd19grlgfx6r4clpjzyd0yfs5n3-fastflowlm-1.0.16/bin/flm --help
       >
       For full logs, run:
         nix log /nix/store/fgl1j73xljn617527vmq5y7ak4hc4iz9-fastflowlm-1.0.16.drv
```
