From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golint: 20160428 -> 20180208
Date: Fri, 23 Feb 2018 04:35:18 +0000
Message-ID: <35375.c367907188@nixpkgs.nixlore.dev>
In-Reply-To: <35375@nixpkgs.nixlore.dev>
References: <35375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35375#issuecomment-367907188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35375&attempt_id=738f13ea-0acf-4dbd-82ce-61e18156bd15)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzrd8fi7x0n464b63lwsp8xdy1rxnpbx-lint-20180208-e14d9b0-bin/bin
patching script interpreter paths in /nix/store/rzrd8fi7x0n464b63lwsp8xdy1rxnpbx-lint-20180208-e14d9b0-bin
checking for references to /build in /nix/store/rzrd8fi7x0n464b63lwsp8xdy1rxnpbx-lint-20180208-e14d9b0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/qq90145s9sznrm2g6wqj50abdd172ssm-lint-20180208-e14d9b0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qq90145s9sznrm2g6wqj50abdd172ssm-lint-20180208-e14d9b0
checking for references to /build in /nix/store/qq90145s9sznrm2g6wqj50abdd172ssm-lint-20180208-e14d9b0...
/nix/store/rzrd8fi7x0n464b63lwsp8xdy1rxnpbx-lint-20180208-e14d9b0-bin
```
