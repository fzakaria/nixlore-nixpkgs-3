From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentracker: 2016-10-02 -> 2018-05-26
Date: Mon, 10 Sep 2018 21:42:33 +0000
Message-ID: <46437.c420071160@nixpkgs.nixlore.dev>
In-Reply-To: <46437@nixpkgs.nixlore.dev>
References: <46437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46437#issuecomment-420071160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46437&attempt_id=9b41e634-04d6-4cf3-b71d-6a29a0bb9963)

Attempted: opentracker

Partial log (click to expand)
```
gcc -o opentracker.debug opentracker.debug.o trackerlogic.debug.o scan_urlencoded_query.debug.o ot_mutex.debug.o ot_stats.debug.o ot_vector.debug.o ot_clean.debug.o ot_udp.debug.o ot_iovec.debug.o ot_fullscrape.debug.o ot_accesslist.debug.o ot_http.debug.o ot_livesync.debug.o ot_rijndael.debug.o -L../libowfat -lowfat -pthread -lpthread -lz
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jjdqy80xh54giildln2l9bbsq2vgvz3h-opentracker-2018-05-26
shrinking /nix/store/jjdqy80xh54giildln2l9bbsq2vgvz3h-opentracker-2018-05-26/bin/opentracker
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjdqy80xh54giildln2l9bbsq2vgvz3h-opentracker-2018-05-26/bin
patching script interpreter paths in /nix/store/jjdqy80xh54giildln2l9bbsq2vgvz3h-opentracker-2018-05-26
checking for references to /build in /nix/store/jjdqy80xh54giildln2l9bbsq2vgvz3h-opentracker-2018-05-26...
/nix/store/jjdqy80xh54giildln2l9bbsq2vgvz3h-opentracker-2018-05-26
```
