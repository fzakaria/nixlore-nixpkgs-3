From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsibreak: init at 0.12.8
Date: Thu, 05 Apr 2018 12:53:17 +0000
Message-ID: <38340.c378925421@nixpkgs.nixlore.dev>
In-Reply-To: <38340@nixpkgs.nixlore.dev>
References: <38340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38340#issuecomment-378925421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38340&attempt_id=255e8b1c-7985-4124-aa1f-8df699c2c477)

Attempted: rsibreak

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g4czskiddws8cdb59i44j3sxdd3fdnf8-rsibreak-0.12.8
shrinking /nix/store/g4czskiddws8cdb59i44j3sxdd3fdnf8-rsibreak-0.12.8/bin/rsibreak
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4czskiddws8cdb59i44j3sxdd3fdnf8-rsibreak-0.12.8/bin
patching script interpreter paths in /nix/store/g4czskiddws8cdb59i44j3sxdd3fdnf8-rsibreak-0.12.8
checking for references to /build in /nix/store/g4czskiddws8cdb59i44j3sxdd3fdnf8-rsibreak-0.12.8...
postPatchMkspecs
postPatchMkspecs
```
