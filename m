From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unittest-cpp: 1.6.1 -> 2.0.0
Date: Wed, 28 Feb 2018 10:53:35 +0000
Message-ID: <36077.c369202869@nixpkgs.nixlore.dev>
In-Reply-To: <36077@nixpkgs.nixlore.dev>
References: <36077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36077#issuecomment-369202869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36077&attempt_id=d3918cc3-f00d-4db6-a65a-3f0de29e8e68)

Partial log (click to expand)
```
/tmp/nix-build-openshot-qt-2.4.1.drv-0/source
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/5qa7n56f5kqmw031rnxgsjaqz8573hd6-openshot-qt-2.4.1/bin/openshot-qt
shrinking RPATHs of ELF executables and libraries in /nix/store/5qa7n56f5kqmw031rnxgsjaqz8573hd6-openshot-qt-2.4.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qa7n56f5kqmw031rnxgsjaqz8573hd6-openshot-qt-2.4.1/lib  /nix/store/5qa7n56f5kqmw031rnxgsjaqz8573hd6-openshot-qt-2.4.1/bin 
patching script interpreter paths in /nix/store/5qa7n56f5kqmw031rnxgsjaqz8573hd6-openshot-qt-2.4.1
checking for references to /tmp/nix-build-openshot-qt-2.4.1.drv-0 in /nix/store/5qa7n56f5kqmw031rnxgsjaqz8573hd6-openshot-qt-2.4.1...
wrapping `/nix/store/5qa7n56f5kqmw031rnxgsjaqz8573hd6-openshot-qt-2.4.1/bin/.openshot-qt-wrapped'...
```
