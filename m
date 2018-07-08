From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-terminal: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 05:38:30 +0000
Message-ID: <43180.c403264018@nixpkgs.nixlore.dev>
In-Reply-To: <43180@nixpkgs.nixlore.dev>
References: <43180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43180#issuecomment-403264018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43180&attempt_id=27843984-8940-4fcf-aeb5-e36b337e6aa3)

Attempted: mate.mate-terminal

Partial log (click to expand)
```
Wrapping program /nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0/bin/mate-terminal.wrapper
shrinking RPATHs of ELF executables and libraries in /nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0
shrinking /nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0/bin/.mate-terminal-wrapped
gzipping man pages under /nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0/bin 
patching script interpreter paths in /nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0
/nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0/bin/.mate-terminal.wrapper-wrapped: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3/bin/perl -w"
checking for references to /tmp/nix-build-mate-terminal-1.21.0.drv-0 in /nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0...
/nix/store/vshcqm7yks8y9p3q7plv10siqzypbfmp-mate-terminal-1.21.0
```
