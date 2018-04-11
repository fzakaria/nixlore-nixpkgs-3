From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-discord: init at 2018-04-10
Date: Wed, 11 Apr 2018 00:30:23 +0000
Message-ID: <38686.c380288843@nixpkgs.nixlore.dev>
In-Reply-To: <38686@nixpkgs.nixlore.dev>
References: <38686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38686#issuecomment-380288843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38686&attempt_id=8e6d12a6-e9e0-495e-ac45-e01e3dca3b99)

Attempted: pidgin-discord

Partial log (click to expand)
```
rm po/it.mo po/es.mo po/ru.mo
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5an8bkg4r9laa9bw40jw9ccadz4zbw1x-pidgin-discord-unstable-2018-04-10
shrinking /nix/store/5an8bkg4r9laa9bw40jw9ccadz4zbw1x-pidgin-discord-unstable-2018-04-10/lib/pidgin/libdiscord.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5an8bkg4r9laa9bw40jw9ccadz4zbw1x-pidgin-discord-unstable-2018-04-10/lib
patching script interpreter paths in /nix/store/5an8bkg4r9laa9bw40jw9ccadz4zbw1x-pidgin-discord-unstable-2018-04-10
checking for references to /build in /nix/store/5an8bkg4r9laa9bw40jw9ccadz4zbw1x-pidgin-discord-unstable-2018-04-10...
/nix/store/5an8bkg4r9laa9bw40jw9ccadz4zbw1x-pidgin-discord-unstable-2018-04-10
```
