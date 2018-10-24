From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sfml: 2.5.0 -> 2.5.1
Date: Wed, 24 Oct 2018 08:48:36 +0000
Message-ID: <48907.c432569601@nixpkgs.nixlore.dev>
In-Reply-To: <48907@nixpkgs.nixlore.dev>
References: <48907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48907#issuecomment-432569601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48907&attempt_id=d391458c-49e7-488d-bb89-ae78b89c435e)

Attempted: sfml

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1
shrinking /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1/lib/libsfml-graphics.so.2.5.1
shrinking /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1/lib/libsfml-window.so.2.5.1
shrinking /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1/lib/libsfml-system.so.2.5.1
shrinking /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1/lib/libsfml-network.so.2.5.1
shrinking /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1/lib/libsfml-audio.so.2.5.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1/lib
patching script interpreter paths in /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1
checking for references to /build in /nix/store/p3zm7iwn17mh1vq77dnsmsandiy9r1bx-sfml-2.5.1...
```
