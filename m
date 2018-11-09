From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.4 -> 4.1.6
Date: Fri, 09 Nov 2018 12:38:12 +0000
Message-ID: <50016.c437347627@nixpkgs.nixlore.dev>
In-Reply-To: <50016@nixpkgs.nixlore.dev>
References: <50016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50016#issuecomment-437347627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50016&attempt_id=8c44b1b8-c13c-4492-8411-15c67306f401)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6
shrinking /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6/sbin/pdns_recursor
shrinking /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6/bin/rec_control
gzipping man pages under /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6/bin  /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6/sbin
patching script interpreter paths in /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6
checking for references to /build in /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6...
moving /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6/sbin/* to /nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6/bin
/nix/store/jmd8djid4gwnrdkwpgr5bag2dj9v2z9n-pdns-recursor-4.1.6
```
