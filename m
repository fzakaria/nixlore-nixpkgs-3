From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-limesdr: init at 1.0.0-RC
Date: Sat, 22 Sep 2018 17:52:44 +0000
Message-ID: <47176.c423761651@nixpkgs.nixlore.dev>
In-Reply-To: <47176@nixpkgs.nixlore.dev>
References: <47176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47176#issuecomment-423761651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47176&attempt_id=30db0f3d-17a7-4942-9199-2486c7015571)

Attempted: gnuradio-limesdr

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gnb41x51rl7717idzdaayy6m7j1my099-gnuradio-limesdr-1.0.0-RC
shrinking /nix/store/gnb41x51rl7717idzdaayy6m7j1my099-gnuradio-limesdr-1.0.0-RC/lib/python2.7/site-packages/limesdr/_limesdr_swig.so
shrinking /nix/store/gnb41x51rl7717idzdaayy6m7j1my099-gnuradio-limesdr-1.0.0-RC/lib/libgnuradio-limesdr.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gnb41x51rl7717idzdaayy6m7j1my099-gnuradio-limesdr-1.0.0-RC/lib
patching script interpreter paths in /nix/store/gnb41x51rl7717idzdaayy6m7j1my099-gnuradio-limesdr-1.0.0-RC
checking for references to /build in /nix/store/gnb41x51rl7717idzdaayy6m7j1my099-gnuradio-limesdr-1.0.0-RC...
/nix/store/gnb41x51rl7717idzdaayy6m7j1my099-gnuradio-limesdr-1.0.0-RC
```
