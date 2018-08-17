From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.49 -> 1.4.50
Date: Fri, 17 Aug 2018 04:33:05 +0000
Message-ID: <45181.c413754717@nixpkgs.nixlore.dev>
In-Reply-To: <45181@nixpkgs.nixlore.dev>
References: <45181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45181#issuecomment-413754717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45181&attempt_id=aabdeecc-24e4-4db2-b4ff-bec5f0fe27e0)

Attempted: lighttpd

Partial log (click to expand)
```
shrinking /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50/lib/mod_webdav.so
shrinking /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50/lib/mod_evasive.so
shrinking /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50/lib/mod_flv_streaming.so
gzipping man pages under /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50/lib  /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50/sbin
patching script interpreter paths in /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50
checking for references to /build in /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50...
moving /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50/sbin/* to /nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50/bin
/nix/store/vql93icsyl7dgk4bxzl8pmyir0sy3l4y-lighttpd-1.4.50
```
