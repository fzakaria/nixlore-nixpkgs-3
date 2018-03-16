From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, firefox-bin: 58.0.2 -> 59.0, firefos-esr: 52.6.0esr -> 52.7.0esr [Critical security fixes]
Date: Fri, 16 Mar 2018 18:47:28 +0000
Message-ID: <37040.c373809817@nixpkgs.nixlore.dev>
In-Reply-To: <37040@nixpkgs.nixlore.dev>
References: <37040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37040#issuecomment-373809817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37040&attempt_id=cd383317-089f-4b29-9734-7f5a9a19632f)

Attempted: firefox

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/35a3a27swkcqhgkk2nbvsm9ajrcl4k9a-adwaita-icon-theme-3.26.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/35a3a27swkcqhgkk2nbvsm9ajrcl4k9a-adwaita-icon-theme-3.26.1
checking for references to /tmp/nix-build-adwaita-icon-theme-3.26.1.drv-0 in /nix/store/35a3a27swkcqhgkk2nbvsm9ajrcl4k9a-adwaita-icon-theme-3.26.1...
cannot build derivation ‘/nix/store/rd7nmvahms34gprb4nnl0riid2c3inia-firefox-59.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rd7nmvahms34gprb4nnl0riid2c3inia-firefox-59.0.drv’ failed
```
