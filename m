From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhub: re-enable sqlite plugin / fix aarch64 build
Date: Thu, 11 Oct 2018 16:12:43 +0000
Message-ID: <48021.c429017618@nixpkgs.nixlore.dev>
In-Reply-To: <48021@nixpkgs.nixlore.dev>
References: <48021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48021#issuecomment-429017618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48021&attempt_id=61ee893b-aa50-4ef5-b8cc-b1ff46ce6dd1)

Attempted: uhub

Partial log (click to expand)
```
shrinking /nix/store/b0b860rlpiaiq6y9bivzr1k5g4sk77fs-uhub-0.5.0-mod_topic/mod_topic.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b0b860rlpiaiq6y9bivzr1k5g4sk77fs-uhub-0.5.0-mod_topic
checking for references to /build in /nix/store/b0b860rlpiaiq6y9bivzr1k5g4sk77fs-uhub-0.5.0-mod_topic...
shrinking RPATHs of ELF executables and libraries in /nix/store/2bbwvwphcj89pg1a7m0xjc2xk14hyf7m-uhub-0.5.0-mod_no_guest_downloads
shrinking /nix/store/2bbwvwphcj89pg1a7m0xjc2xk14hyf7m-uhub-0.5.0-mod_no_guest_downloads/mod_no_guest_downloads.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2bbwvwphcj89pg1a7m0xjc2xk14hyf7m-uhub-0.5.0-mod_no_guest_downloads
checking for references to /build in /nix/store/2bbwvwphcj89pg1a7m0xjc2xk14hyf7m-uhub-0.5.0-mod_no_guest_downloads...
/nix/store/8dv3dsidm7i3sc2zazqd5hf456m9463b-uhub-0.5.0
```
