From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libetpan: 1.6 -> 1.8
Date: Thu, 08 Mar 2018 05:21:01 +0000
Message-ID: <36488.c371382335@nixpkgs.nixlore.dev>
In-Reply-To: <36488@nixpkgs.nixlore.dev>
References: <36488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36488#issuecomment-371382335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36488&attempt_id=b7699384-3c53-4933-bb46-5e33d148c5f9)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gsyn12i99p3ayn7naj6ngx9mdgazwb95-claws-mail-3.16.0/lib  /nix/store/gsyn12i99p3ayn7naj6ngx9mdgazwb95-claws-mail-3.16.0/bin
patching script interpreter paths in /nix/store/gsyn12i99p3ayn7naj6ngx9mdgazwb95-claws-mail-3.16.0
checking for references to /build in /nix/store/gsyn12i99p3ayn7naj6ngx9mdgazwb95-claws-mail-3.16.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/q79n8di6615l9vpvwqfn5a1iw8wisa10-claws-mail-3.16.0-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q79n8di6615l9vpvwqfn5a1iw8wisa10-claws-mail-3.16.0-dev/lib
patching script interpreter paths in /nix/store/q79n8di6615l9vpvwqfn5a1iw8wisa10-claws-mail-3.16.0-dev
checking for references to /build in /nix/store/q79n8di6615l9vpvwqfn5a1iw8wisa10-claws-mail-3.16.0-dev...
[31;1merror:[0m build of '/nix/store/xyhr2rg1wj82b3c226mrwsr23303mav2-mailcore2-0.5.1.drv' failed
```
