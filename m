From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-limesdr: init at 1.0.0-RC
Date: Sat, 22 Sep 2018 17:49:33 +0000
Message-ID: <47176.c423761459@nixpkgs.nixlore.dev>
In-Reply-To: <47176@nixpkgs.nixlore.dev>
References: <47176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47176#issuecomment-423761459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47176&attempt_id=81b51d68-523b-4482-8bdb-6bd8b5cb0dc2)

Attempted: gnuradio-limesdr

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kmcr0w06sskpy8262fajh1aprhdpy0rb-gnuradio-limesdr-1.0.0-RC
shrinking /nix/store/kmcr0w06sskpy8262fajh1aprhdpy0rb-gnuradio-limesdr-1.0.0-RC/lib/libgnuradio-limesdr.so
shrinking /nix/store/kmcr0w06sskpy8262fajh1aprhdpy0rb-gnuradio-limesdr-1.0.0-RC/lib/python2.7/site-packages/limesdr/_limesdr_swig.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kmcr0w06sskpy8262fajh1aprhdpy0rb-gnuradio-limesdr-1.0.0-RC/lib
patching script interpreter paths in /nix/store/kmcr0w06sskpy8262fajh1aprhdpy0rb-gnuradio-limesdr-1.0.0-RC
checking for references to /build in /nix/store/kmcr0w06sskpy8262fajh1aprhdpy0rb-gnuradio-limesdr-1.0.0-RC...
/nix/store/kmcr0w06sskpy8262fajh1aprhdpy0rb-gnuradio-limesdr-1.0.0-RC
```
