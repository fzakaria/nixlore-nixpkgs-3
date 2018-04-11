From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-discord: init at 2018-04-10
Date: Wed, 11 Apr 2018 01:22:06 +0000
Message-ID: <38686.c380296293@nixpkgs.nixlore.dev>
In-Reply-To: <38686@nixpkgs.nixlore.dev>
References: <38686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38686#issuecomment-380296293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38686&attempt_id=22a43ce3-61f6-4dd8-951a-c8a42bccb61c)

Attempted: pidgin-discord

Partial log (click to expand)
```
rm po/it.mo po/es.mo po/ru.mo
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nypphn2xgd2himyvxbwsnjrzmx7z4gwp-pidgin-discord-unstable-2018-04-10
shrinking /nix/store/nypphn2xgd2himyvxbwsnjrzmx7z4gwp-pidgin-discord-unstable-2018-04-10/lib/pidgin/libdiscord.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nypphn2xgd2himyvxbwsnjrzmx7z4gwp-pidgin-discord-unstable-2018-04-10/lib
patching script interpreter paths in /nix/store/nypphn2xgd2himyvxbwsnjrzmx7z4gwp-pidgin-discord-unstable-2018-04-10
checking for references to /build in /nix/store/nypphn2xgd2himyvxbwsnjrzmx7z4gwp-pidgin-discord-unstable-2018-04-10...
/nix/store/nypphn2xgd2himyvxbwsnjrzmx7z4gwp-pidgin-discord-unstable-2018-04-10
```
