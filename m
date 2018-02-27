From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libre: 0.5.6 -> 0.5.7
Date: Tue, 27 Feb 2018 06:03:49 +0000
Message-ID: <35799.c368757782@nixpkgs.nixlore.dev>
In-Reply-To: <35799@nixpkgs.nixlore.dev>
References: <35799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35799#issuecomment-368757782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35799&attempt_id=22e8108b-4da3-41b1-88c3-a6b47de16c72)

Partial log (click to expand)
```
install -m 0644 libre.pc /nix/store/flnmjxr20pwpgi7d35361gh6xwai8d07-libre-0.5.7/lib/pkgconfig
install -m 0644 mk/re.mk /nix/store/flnmjxr20pwpgi7d35361gh6xwai8d07-libre-0.5.7/share/re
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/flnmjxr20pwpgi7d35361gh6xwai8d07-libre-0.5.7
shrinking /nix/store/flnmjxr20pwpgi7d35361gh6xwai8d07-libre-0.5.7/lib/libre.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/flnmjxr20pwpgi7d35361gh6xwai8d07-libre-0.5.7/lib 
patching script interpreter paths in /nix/store/flnmjxr20pwpgi7d35361gh6xwai8d07-libre-0.5.7
checking for references to /tmp/nix-build-libre-0.5.7.drv-0 in /nix/store/flnmjxr20pwpgi7d35361gh6xwai8d07-libre-0.5.7...
/nix/store/flnmjxr20pwpgi7d35361gh6xwai8d07-libre-0.5.7
```
