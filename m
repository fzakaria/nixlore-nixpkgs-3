From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.2 -> 9.12.2-P2
Date: Tue, 25 Sep 2018 14:43:40 +0000
Message-ID: <47324.c424372456@nixpkgs.nixlore.dev>
In-Reply-To: <47324@nixpkgs.nixlore.dev>
References: <47324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47324#issuecomment-424372456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47324&attempt_id=a7ca7e1c-96f6-403c-bf59-ae75455b7ed2)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vlsnxc06ijw44h9f8qm963xirl2nrhsm-bind-9.12.2-P2-dnsutils/bin
patching script interpreter paths in /nix/store/vlsnxc06ijw44h9f8qm963xirl2nrhsm-bind-9.12.2-P2-dnsutils
checking for references to /build in /nix/store/vlsnxc06ijw44h9f8qm963xirl2nrhsm-bind-9.12.2-P2-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/41d7ilidcl7q6c11z6r21lmaqb3pyi7r-bind-9.12.2-P2-host
shrinking /nix/store/41d7ilidcl7q6c11z6r21lmaqb3pyi7r-bind-9.12.2-P2-host/bin/host
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/41d7ilidcl7q6c11z6r21lmaqb3pyi7r-bind-9.12.2-P2-host/bin
patching script interpreter paths in /nix/store/41d7ilidcl7q6c11z6r21lmaqb3pyi7r-bind-9.12.2-P2-host
checking for references to /build in /nix/store/41d7ilidcl7q6c11z6r21lmaqb3pyi7r-bind-9.12.2-P2-host...
/nix/store/7fq3l1c7vfxhsvsn8qi0l4dx6xi9lr1i-bind-9.12.2-P2
```
