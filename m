From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thefuck: 3.26 -> 3.27
Date: Tue, 22 May 2018 20:13:36 +0000
Message-ID: <40936.c391125097@nixpkgs.nixlore.dev>
In-Reply-To: <40936@nixpkgs.nixlore.dev>
References: <40936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40936#issuecomment-391125097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40936&attempt_id=c23aa0c5-20c4-4d41-84a3-c81fbb65ce60)

Attempted: thefuck

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r1vcy048i7m4jbnkb4gas3819x1rv81b-thefuck-3.27
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1vcy048i7m4jbnkb4gas3819x1rv81b-thefuck-3.27/lib  /nix/store/r1vcy048i7m4jbnkb4gas3819x1rv81b-thefuck-3.27/bin
patching script interpreter paths in /nix/store/r1vcy048i7m4jbnkb4gas3819x1rv81b-thefuck-3.27
checking for references to /build in /nix/store/r1vcy048i7m4jbnkb4gas3819x1rv81b-thefuck-3.27...
wrapping `/nix/store/r1vcy048i7m4jbnkb4gas3819x1rv81b-thefuck-3.27/bin/thefuck'...
wrapping `/nix/store/r1vcy048i7m4jbnkb4gas3819x1rv81b-thefuck-3.27/bin/fuck'...
/nix/store/r1vcy048i7m4jbnkb4gas3819x1rv81b-thefuck-3.27
```
