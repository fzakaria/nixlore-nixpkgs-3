From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.aac-tactics: enable for Coq 8.7 and 8.8
Date: Fri, 01 Jun 2018 17:30:36 +0000
Message-ID: <41351.c393951993@nixpkgs.nixlore.dev>
In-Reply-To: <41351@nixpkgs.nixlore.dev>
References: <41351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41351#issuecomment-393951993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41351&attempt_id=006a0d07-f6b4-4331-a0a4-ddccf395bccc)

Attempted: coqPackages_8_8.contribs.aac-tactics, coqPackages_8_7.contribs.aac-tactics

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w371dsa7cxizpkgd10aif8hrrvpdvd1i-coq8.8-aac-tactics-20180530
shrinking /nix/store/w371dsa7cxizpkgd10aif8hrrvpdvd1i-coq8.8-aac-tactics-20180530/lib/coq/8.8/user-contrib/AAC_tactics/aac.cmxs
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w371dsa7cxizpkgd10aif8hrrvpdvd1i-coq8.8-aac-tactics-20180530/lib
patching script interpreter paths in /nix/store/w371dsa7cxizpkgd10aif8hrrvpdvd1i-coq8.8-aac-tactics-20180530
checking for references to /build in /nix/store/w371dsa7cxizpkgd10aif8hrrvpdvd1i-coq8.8-aac-tactics-20180530...
/nix/store/w371dsa7cxizpkgd10aif8hrrvpdvd1i-coq8.8-aac-tactics-20180530
/nix/store/vrr3z7gsk32arxw35jfq98hrc2hgibrd-coq8.7-aac-tactics-20180530
```
