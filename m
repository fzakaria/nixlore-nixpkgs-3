From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add licenses
Date: Thu, 11 Oct 2018 21:51:31 +0000
Message-ID: <45282.c429131385@nixpkgs.nixlore.dev>
In-Reply-To: <45282@nixpkgs.nixlore.dev>
References: <45282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45282#issuecomment-429131385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45282&attempt_id=603b379c-5ef8-467d-b96d-925443e7ca52)

Attempted: pkgsCross.aarch64-multiplatform.systemd

Partial log (click to expand)
```
Message: Using /nix/store/8x7xz76nc3jdykjhdrd408xm7i761xrs-kbd-2.0.4-aarch64-unknown-linux-gnu/bin/setfont for setfont
Program gperf found: YES (/nix/store/fjy4wlrardq8frky0cq7a71ifscgxaan-gperf-3.1/bin/gperf)
Message: gperf len type is size_t
Has header "sys/capability.h": NO

meson.build:597:8: ERROR:  Problem encountered: POSIX caps headers not found

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/yqcgb2ihfamxj08km24pjbvmhxkrvjfr-systemd-239-aarch64-unknown-linux-gnu.drv' failed with exit code 1
error: build of '/nix/store/yqcgb2ihfamxj08km24pjbvmhxkrvjfr-systemd-239-aarch64-unknown-linux-gnu.drv' failed
```
