From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-addrlookup: 7 -> 9
Date: Sun, 11 Feb 2018 14:04:52 +0000
Message-ID: <34833.c364754005@nixpkgs.nixlore.dev>
In-Reply-To: <34833@nixpkgs.nixlore.dev>
References: <34833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34833#issuecomment-364754005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34833&attempt_id=1b6360fe-8afc-46b5-b66a-8bab135509dd)

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4fm5bay4jzlng4d2lwj8b7mcbbrf7ll0-notmuch-addrlookup-9
shrinking /nix/store/4fm5bay4jzlng4d2lwj8b7mcbbrf7ll0-notmuch-addrlookup-9/bin/notmuch-addrlookup
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fm5bay4jzlng4d2lwj8b7mcbbrf7ll0-notmuch-addrlookup-9/bin 
patching script interpreter paths in /nix/store/4fm5bay4jzlng4d2lwj8b7mcbbrf7ll0-notmuch-addrlookup-9
checking for references to /tmp/nix-build-notmuch-addrlookup-9.drv-0 in /nix/store/4fm5bay4jzlng4d2lwj8b7mcbbrf7ll0-notmuch-addrlookup-9...
/nix/store/4fm5bay4jzlng4d2lwj8b7mcbbrf7ll0-notmuch-addrlookup-9
```
