From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: 0.4.0 -> 0.4.1
Date: Thu, 24 May 2018 17:49:11 +0000
Message-ID: <41030.c391802332@nixpkgs.nixlore.dev>
In-Reply-To: <41030@nixpkgs.nixlore.dev>
References: <41030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41030#issuecomment-391802332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41030&attempt_id=1835c941-5b1f-4ec8-a5a3-e160c8501127)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bcnas90ydf8333z1bx8fwq51bjjj8psr-nheko-0.4.1
shrinking /nix/store/bcnas90ydf8333z1bx8fwq51bjjj8psr-nheko-0.4.1/bin/nheko
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bcnas90ydf8333z1bx8fwq51bjjj8psr-nheko-0.4.1/bin
patching script interpreter paths in /nix/store/bcnas90ydf8333z1bx8fwq51bjjj8psr-nheko-0.4.1
checking for references to /build in /nix/store/bcnas90ydf8333z1bx8fwq51bjjj8psr-nheko-0.4.1...
postPatchMkspecs
/nix/store/bcnas90ydf8333z1bx8fwq51bjjj8psr-nheko-0.4.1
```
