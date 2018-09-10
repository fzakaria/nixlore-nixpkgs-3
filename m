From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentracker: 2016-10-02 -> 2018-05-26
Date: Mon, 10 Sep 2018 21:43:05 +0000
Message-ID: <46437.c420071311@nixpkgs.nixlore.dev>
In-Reply-To: <46437@nixpkgs.nixlore.dev>
References: <46437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46437#issuecomment-420071311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46437&attempt_id=1e4871a2-7992-4eb7-8a09-71535a854461)

Attempted: opentracker

Partial log (click to expand)
```
gcc -o opentracker.debug opentracker.debug.o trackerlogic.debug.o scan_urlencoded_query.debug.o ot_mutex.debug.o ot_stats.debug.o ot_vector.debug.o ot_clean.debug.o ot_udp.debug.o ot_iovec.debug.o ot_fullscrape.debug.o ot_accesslist.debug.o ot_http.debug.o ot_livesync.debug.o ot_rijndael.debug.o -L../libowfat -lowfat -pthread -lpthread -lz
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mic2qfq5mhk3b0zihjkbr313hqy6iin5-opentracker-2018-05-26
shrinking /nix/store/mic2qfq5mhk3b0zihjkbr313hqy6iin5-opentracker-2018-05-26/bin/opentracker
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mic2qfq5mhk3b0zihjkbr313hqy6iin5-opentracker-2018-05-26/bin
patching script interpreter paths in /nix/store/mic2qfq5mhk3b0zihjkbr313hqy6iin5-opentracker-2018-05-26
checking for references to /build in /nix/store/mic2qfq5mhk3b0zihjkbr313hqy6iin5-opentracker-2018-05-26...
/nix/store/mic2qfq5mhk3b0zihjkbr313hqy6iin5-opentracker-2018-05-26
```
