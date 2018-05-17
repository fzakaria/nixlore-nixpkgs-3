From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.10 -> 0.5.10.1
Date: Thu, 17 May 2018 15:04:34 +0000
Message-ID: <40677.c389899305@nixpkgs.nixlore.dev>
In-Reply-To: <40677@nixpkgs.nixlore.dev>
References: <40677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40677#issuecomment-389899305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40677&attempt_id=4eb4349c-9d5a-479b-a7b5-055859f3d6c8)

Attempted: dash

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dash-0.5.10.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xdfhswm4pr989ad5582dphj02nlhd09g-dash-0.5.10.1
shrinking /nix/store/xdfhswm4pr989ad5582dphj02nlhd09g-dash-0.5.10.1/bin/dash
gzipping man pages under /nix/store/xdfhswm4pr989ad5582dphj02nlhd09g-dash-0.5.10.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xdfhswm4pr989ad5582dphj02nlhd09g-dash-0.5.10.1/bin
patching script interpreter paths in /nix/store/xdfhswm4pr989ad5582dphj02nlhd09g-dash-0.5.10.1
checking for references to /build in /nix/store/xdfhswm4pr989ad5582dphj02nlhd09g-dash-0.5.10.1...
/nix/store/xdfhswm4pr989ad5582dphj02nlhd09g-dash-0.5.10.1
```
