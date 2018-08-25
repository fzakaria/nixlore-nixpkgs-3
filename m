From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.9 -> 0.6.0
Date: Sat, 25 Aug 2018 06:51:20 +0000
Message-ID: <45617.c415945605@nixpkgs.nixlore.dev>
In-Reply-To: <45617@nixpkgs.nixlore.dev>
References: <45617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45617#issuecomment-415945605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45617&attempt_id=1c3fdf77-f546-491e-8aab-06b7e6035ca8)

Attempted: sequeler

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/5gycxsznr77pjd8jviz90b7v6nmdm9vf-sequeler-0.6.0/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/5gycxsznr77pjd8jviz90b7v6nmdm9vf-sequeler-0.6.0
shrinking /nix/store/5gycxsznr77pjd8jviz90b7v6nmdm9vf-sequeler-0.6.0/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5gycxsznr77pjd8jviz90b7v6nmdm9vf-sequeler-0.6.0/bin
patching script interpreter paths in /nix/store/5gycxsznr77pjd8jviz90b7v6nmdm9vf-sequeler-0.6.0
checking for references to /build in /nix/store/5gycxsznr77pjd8jviz90b7v6nmdm9vf-sequeler-0.6.0...
```
