From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtitle: 0.3 -> 0.4.3
Date: Wed, 28 Feb 2018 05:29:00 +0000
Message-ID: <36097.c369126345@nixpkgs.nixlore.dev>
In-Reply-To: <36097@nixpkgs.nixlore.dev>
References: <36097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36097#issuecomment-369126345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36097&attempt_id=bfc6f09c-8ef0-49da-90cf-93325dc16ab5)

Partial log (click to expand)
```
mkdir -p "/nix/store/pxkzrgjcbd0ppv4xgnwml53xaswbb899-xtitle-0.4.3/bin"
cp -p xtitle "/nix/store/pxkzrgjcbd0ppv4xgnwml53xaswbb899-xtitle-0.4.3/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pxkzrgjcbd0ppv4xgnwml53xaswbb899-xtitle-0.4.3
shrinking /nix/store/pxkzrgjcbd0ppv4xgnwml53xaswbb899-xtitle-0.4.3/bin/xtitle
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxkzrgjcbd0ppv4xgnwml53xaswbb899-xtitle-0.4.3/bin 
patching script interpreter paths in /nix/store/pxkzrgjcbd0ppv4xgnwml53xaswbb899-xtitle-0.4.3
checking for references to /tmp/nix-build-xtitle-0.4.3.drv-0 in /nix/store/pxkzrgjcbd0ppv4xgnwml53xaswbb899-xtitle-0.4.3...
/nix/store/pxkzrgjcbd0ppv4xgnwml53xaswbb899-xtitle-0.4.3
```
