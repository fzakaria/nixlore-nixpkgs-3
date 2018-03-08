From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2hcl: init at 0.0.6
Date: Thu, 08 Mar 2018 15:38:48 +0000
Message-ID: <36482.c371524684@nixpkgs.nixlore.dev>
In-Reply-To: <36482@nixpkgs.nixlore.dev>
References: <36482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36482#issuecomment-371524684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36482&attempt_id=d57aa3d5-9ec4-44f0-87b8-9ce41b0fd3ca)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/km43g4xgxr19m0987admdws50mzb46p4-json2hcl-0.0.6-bin/bin
patching script interpreter paths in /nix/store/km43g4xgxr19m0987admdws50mzb46p4-json2hcl-0.0.6-bin
checking for references to /build in /nix/store/km43g4xgxr19m0987admdws50mzb46p4-json2hcl-0.0.6-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/j7s84y5mrrfivjzp5prd91niaha3lqri-json2hcl-0.0.6
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/j7s84y5mrrfivjzp5prd91niaha3lqri-json2hcl-0.0.6
checking for references to /build in /nix/store/j7s84y5mrrfivjzp5prd91niaha3lqri-json2hcl-0.0.6...
/nix/store/km43g4xgxr19m0987admdws50mzb46p4-json2hcl-0.0.6-bin
```
