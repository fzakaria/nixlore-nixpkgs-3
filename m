From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.7.0 -> 3.7.1
Date: Tue, 16 Oct 2018 07:25:38 +0000
Message-ID: <48536.c430130022@nixpkgs.nixlore.dev>
In-Reply-To: <48536@nixpkgs.nixlore.dev>
References: <48536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48536#issuecomment-430130022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48536&attempt_id=9570a737-7cd0-4c0d-8f53-5c439168b2f7)

Attempted: clipgrab

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6apc0zni8h8acy95kf7l8w6mbynig7m4-clipgrab-3.7.1
shrinking /nix/store/6apc0zni8h8acy95kf7l8w6mbynig7m4-clipgrab-3.7.1/bin/clipgrab
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6apc0zni8h8acy95kf7l8w6mbynig7m4-clipgrab-3.7.1/bin
patching script interpreter paths in /nix/store/6apc0zni8h8acy95kf7l8w6mbynig7m4-clipgrab-3.7.1
checking for references to /build in /nix/store/6apc0zni8h8acy95kf7l8w6mbynig7m4-clipgrab-3.7.1...
/nix/store/6apc0zni8h8acy95kf7l8w6mbynig7m4-clipgrab-3.7.1
```
