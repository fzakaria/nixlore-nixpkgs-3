From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.0 -> 2.4.1
Date: Tue, 19 Jun 2018 06:24:17 +0000
Message-ID: <42209.c398287951@nixpkgs.nixlore.dev>
In-Reply-To: <42209@nixpkgs.nixlore.dev>
References: <42209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42209#issuecomment-398287951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42209&attempt_id=44e0acb3-ad33-49ce-8659-344571098ce8)

Attempted: smcroute

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1
shrinking /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1/sbin/smcrouted
shrinking /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1/sbin/smcroutectl
gzipping man pages under /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1/lib  /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1/sbin
patching script interpreter paths in /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1
checking for references to /build in /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1...
moving /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1/sbin/* to /nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1/bin
/nix/store/919h9vn683b5whq3229sl3f907m1jsik-smcroute-2.4.1
```
