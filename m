From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Wed, 21 Feb 2018 09:19:51 +0000
Message-ID: <35245.c367261678@nixpkgs.nixlore.dev>
In-Reply-To: <35245@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#issuecomment-367261678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35245&attempt_id=2fed4eb0-eaef-4c37-a9c3-96fffa4b09c8)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g1hwq3mr4fdq7g5qicri20gb7hd1bxq8-pulseaudio-dlna-2017-11-01
gzipping man pages under /nix/store/g1hwq3mr4fdq7g5qicri20gb7hd1bxq8-pulseaudio-dlna-2017-11-01/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1hwq3mr4fdq7g5qicri20gb7hd1bxq8-pulseaudio-dlna-2017-11-01/lib  /nix/store/g1hwq3mr4fdq7g5qicri20gb7hd1bxq8-pulseaudio-dlna-2017-11-01/bin 
patching script interpreter paths in /nix/store/g1hwq3mr4fdq7g5qicri20gb7hd1bxq8-pulseaudio-dlna-2017-11-01
checking for references to /tmp/nix-build-pulseaudio-dlna-2017-11-01.drv-0 in /nix/store/g1hwq3mr4fdq7g5qicri20gb7hd1bxq8-pulseaudio-dlna-2017-11-01...
wrapping `/nix/store/g1hwq3mr4fdq7g5qicri20gb7hd1bxq8-pulseaudio-dlna-2017-11-01/bin/pulseaudio-dlna'...
/nix/store/3zik190r9lxzvg2d022wfkajak3i4zd9-python2.7-notify2-0.3.1
/nix/store/30rxrg124ya5dylib8wncmix13rxvfqm-python3.6-notify2-0.3.1
/nix/store/g1hwq3mr4fdq7g5qicri20gb7hd1bxq8-pulseaudio-dlna-2017-11-01
```
