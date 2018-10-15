From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport 18.09: haskellPackages.cryptonite: fix for aarch64 and re-enable tests
Date: Mon, 15 Oct 2018 21:58:10 +0000
Message-ID: <48486.c430028999@nixpkgs.nixlore.dev>
In-Reply-To: <48486@nixpkgs.nixlore.dev>
References: <48486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48486#issuecomment-430028999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48486&attempt_id=2edc0a36-11f4-4f13-9b50-d33062aa000e)

Attempted: haskellPackages.cryptonite

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ww4frrycgxim2y748xy65vbpfiny55x9-cryptonite-0.25/lib
patching script interpreter paths in /nix/store/ww4frrycgxim2y748xy65vbpfiny55x9-cryptonite-0.25
checking for references to /build in /nix/store/ww4frrycgxim2y748xy65vbpfiny55x9-cryptonite-0.25...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/wf4al2vz7h9sgqk4pxiw2hgx0dypdwgg-cryptonite-0.25-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wf4al2vz7h9sgqk4pxiw2hgx0dypdwgg-cryptonite-0.25-doc
checking for references to /build in /nix/store/wf4al2vz7h9sgqk4pxiw2hgx0dypdwgg-cryptonite-0.25-doc...
/nix/store/ww4frrycgxim2y748xy65vbpfiny55x9-cryptonite-0.25
```
