From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox, firefox-bin: 59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr [Critical security fixes]
Date: Sat, 17 Mar 2018 20:27:19 +0000
Message-ID: <37208.c373950162@nixpkgs.nixlore.dev>
In-Reply-To: <37208@nixpkgs.nixlore.dev>
References: <37208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37208#issuecomment-373950162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37208&attempt_id=41f6b443-7579-46fe-bed9-bdbaff124585)

Attempted: firefox, firefox-esr

The following builds were skipped because they don't evaluate on aarch64-linux: firefox-bin

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gik3sm0x56h3vxg8nflzwvy5k6dyknh2-adwaita-icon-theme-3.26.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/gik3sm0x56h3vxg8nflzwvy5k6dyknh2-adwaita-icon-theme-3.26.1
checking for references to /build in /nix/store/gik3sm0x56h3vxg8nflzwvy5k6dyknh2-adwaita-icon-theme-3.26.1...
cannot build derivation '/nix/store/pbh1pbcvsw3hp5654c14hyf6a8blma2f-firefox-52.7.2esr.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8j63dshkdn1iz9klmhxhs2lizpfdll60-firefox-59.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8j63dshkdn1iz9klmhxhs2lizpfdll60-firefox-59.0.1.drv', '/nix/store/pbh1pbcvsw3hp5654c14hyf6a8blma2f-firefox-52.7.2esr.drv' failed
```
