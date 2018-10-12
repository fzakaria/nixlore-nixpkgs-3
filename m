From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: upgrade to 2018-10-11
Date: Fri, 12 Oct 2018 13:42:47 +0000
Message-ID: <48243.c429329957@nixpkgs.nixlore.dev>
In-Reply-To: <48243@nixpkgs.nixlore.dev>
References: <48243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48243#issuecomment-429329957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48243&attempt_id=368ecee1-a13d-44ec-8dfc-4d328eab1835)

Attempted: bazel-buildtools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4vnf8lgvbv8d0744mmi7lnrn4xn44ayf-bazel-buildtools-unstable-2018-10-11-bin/bin
patching script interpreter paths in /nix/store/4vnf8lgvbv8d0744mmi7lnrn4xn44ayf-bazel-buildtools-unstable-2018-10-11-bin
checking for references to /build in /nix/store/4vnf8lgvbv8d0744mmi7lnrn4xn44ayf-bazel-buildtools-unstable-2018-10-11-bin...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/4vnf8lgvbv8d0744mmi7lnrn4xn44ayf-bazel-buildtools-unstable-2018-10-11-bin
```
