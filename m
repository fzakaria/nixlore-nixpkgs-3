From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: remove darwin patch
Date: Mon, 07 May 2018 18:19:22 +0000
Message-ID: <40137.c387155828@nixpkgs.nixlore.dev>
In-Reply-To: <40137@nixpkgs.nixlore.dev>
References: <40137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40137#issuecomment-387155828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40137&attempt_id=9f488793-1d39-4053-bea9-c3870f77d3d7)

Attempted: mbedtls

Partial log (click to expand)
```
test_suite_x509parse .............................................. PASS
test_suite_x509write .............................................. PASS
test_suite_xtea ................................................... PASS
------------------------------------------------------------------------
PASSED (60 suites, 6533 tests run)
installing
install flags: install SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash SHARED=1 DLEXT=dylib DESTDIR=\$\{out\}
error: install_name_tool: input file: /nix/store/l8lhmxa12nxax6y8iy0f111fx0xvjhis-mbedtls-2.9.0/bin/mbedtls_udp_proxy_wrapper.sh is not a Mach-O file
builder for '/nix/store/wvwwddppzyspy005lav3hwcfdz7ssc41-mbedtls-2.9.0.drv' failed with exit code 1
error: build of '/nix/store/wvwwddppzyspy005lav3hwcfdz7ssc41-mbedtls-2.9.0.drv' failed
```
