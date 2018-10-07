From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhub: re-enable sqlite plugin / fix aarch64 build
Date: Sun, 07 Oct 2018 23:11:46 +0000
Message-ID: <48021.c427695280@nixpkgs.nixlore.dev>
In-Reply-To: <48021@nixpkgs.nixlore.dev>
References: <48021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48021#issuecomment-427695280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48021&attempt_id=88b33a65-4c84-413c-80fb-51623d33049d)

Attempted: uhub

Partial log (click to expand)
```
shrinking /nix/store/3xcrcyjcqv5xlx2539jnir7mlv14n2rp-uhub-0.5.0-mod_topic/mod_topic.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3xcrcyjcqv5xlx2539jnir7mlv14n2rp-uhub-0.5.0-mod_topic
checking for references to /build in /nix/store/3xcrcyjcqv5xlx2539jnir7mlv14n2rp-uhub-0.5.0-mod_topic...
shrinking RPATHs of ELF executables and libraries in /nix/store/flz6hm05p7h8f9r7vvgq5jy1nssyzhs7-uhub-0.5.0-mod_no_guest_downloads
shrinking /nix/store/flz6hm05p7h8f9r7vvgq5jy1nssyzhs7-uhub-0.5.0-mod_no_guest_downloads/mod_no_guest_downloads.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/flz6hm05p7h8f9r7vvgq5jy1nssyzhs7-uhub-0.5.0-mod_no_guest_downloads
checking for references to /build in /nix/store/flz6hm05p7h8f9r7vvgq5jy1nssyzhs7-uhub-0.5.0-mod_no_guest_downloads...
/nix/store/074jxpwvkf7av0ci30063hqkdsvc59z5-uhub-0.5.0
```
