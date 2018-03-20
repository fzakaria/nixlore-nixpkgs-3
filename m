From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.lgi: 0.9.1 -> 0.9.2
Date: Tue, 20 Mar 2018 17:10:28 +0000
Message-ID: <37468.c374679715@nixpkgs.nixlore.dev>
In-Reply-To: <37468@nixpkgs.nixlore.dev>
References: <37468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37468#issuecomment-374679715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37468&attempt_id=c7d890e2-c488-4bfd-bd6a-bfdee1e0d302)

Attempted: lua51Packages.lgi

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q6lcshhmi0dn8ndz2jz9nlircfww4fcm-lgi-0.9.2
shrinking /nix/store/q6lcshhmi0dn8ndz2jz9nlircfww4fcm-lgi-0.9.2/lib/lua/5.1/lgi/corelgilua51.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q6lcshhmi0dn8ndz2jz9nlircfww4fcm-lgi-0.9.2/lib
patching script interpreter paths in /nix/store/q6lcshhmi0dn8ndz2jz9nlircfww4fcm-lgi-0.9.2
checking for references to /tmp/nix-build-lgi-0.9.2.drv-0 in /nix/store/q6lcshhmi0dn8ndz2jz9nlircfww4fcm-lgi-0.9.2...
/nix/store/q6lcshhmi0dn8ndz2jz9nlircfww4fcm-lgi-0.9.2
```
