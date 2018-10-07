From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhub: re-enable sqlite plugin / fix aarch64 build
Date: Sun, 07 Oct 2018 21:44:04 +0000
Message-ID: <48021.c427689605@nixpkgs.nixlore.dev>
In-Reply-To: <48021@nixpkgs.nixlore.dev>
References: <48021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48021#issuecomment-427689605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48021&attempt_id=3c1b16e6-771d-4d0a-9bc5-edf84bb83a6d)

Attempted: uhub

Partial log (click to expand)
```
shrinking /nix/store/w4y05bzmwpdrjjsc7dlqhc916c5ldrpc-uhub-0.5.0-mod_topic/mod_topic.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w4y05bzmwpdrjjsc7dlqhc916c5ldrpc-uhub-0.5.0-mod_topic
checking for references to /build in /nix/store/w4y05bzmwpdrjjsc7dlqhc916c5ldrpc-uhub-0.5.0-mod_topic...
shrinking RPATHs of ELF executables and libraries in /nix/store/phvic0adhjsl51yda6a1hhhd6i1xbayr-uhub-0.5.0-mod_no_guest_downloads
shrinking /nix/store/phvic0adhjsl51yda6a1hhhd6i1xbayr-uhub-0.5.0-mod_no_guest_downloads/mod_no_guest_downloads.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/phvic0adhjsl51yda6a1hhhd6i1xbayr-uhub-0.5.0-mod_no_guest_downloads
checking for references to /build in /nix/store/phvic0adhjsl51yda6a1hhhd6i1xbayr-uhub-0.5.0-mod_no_guest_downloads...
/nix/store/fg4bqcdl6s7dbn4mq7wsz6fd1bz5prj3-uhub-0.5.0
```
