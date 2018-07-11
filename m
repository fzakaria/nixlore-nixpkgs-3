From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: 2.0.17 -> 2.0.17.1
Date: Wed, 11 Jul 2018 04:33:36 +0000
Message-ID: <43317.c404042154@nixpkgs.nixlore.dev>
In-Reply-To: <43317@nixpkgs.nixlore.dev>
References: <43317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43317#issuecomment-404042154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43317&attempt_id=f13e1a82-104e-4607-8e2b-8cc0470d1a1c)

Attempted: uwsgi

Partial log (click to expand)
```
total build time: 17 seconds
*** uWSGI is ready, launch it with ./uwsgi ***
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nag6v8mbgdwg1wkykfdk6il4z72q0073-uwsgi-2.0.17.1
shrinking /nix/store/nag6v8mbgdwg1wkykfdk6il4z72q0073-uwsgi-2.0.17.1/bin/uwsgi
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nag6v8mbgdwg1wkykfdk6il4z72q0073-uwsgi-2.0.17.1/lib  /nix/store/nag6v8mbgdwg1wkykfdk6il4z72q0073-uwsgi-2.0.17.1/bin
patching script interpreter paths in /nix/store/nag6v8mbgdwg1wkykfdk6il4z72q0073-uwsgi-2.0.17.1
checking for references to /build in /nix/store/nag6v8mbgdwg1wkykfdk6il4z72q0073-uwsgi-2.0.17.1...
```
