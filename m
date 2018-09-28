From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 14:32:57 +0000
Message-ID: <47442.c425455096@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425455096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=4de2c7f7-363f-4b73-afec-e5cdb895fabb)

Attempted: gmic_krita_qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2i1f7ccfwbsqyqpac8naxnwqbmfjmrzp-gmic_krita_qt-2.3.6
shrinking /nix/store/2i1f7ccfwbsqyqpac8naxnwqbmfjmrzp-gmic_krita_qt-2.3.6/bin/gmic_krita_qt
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2i1f7ccfwbsqyqpac8naxnwqbmfjmrzp-gmic_krita_qt-2.3.6/bin
patching script interpreter paths in /nix/store/2i1f7ccfwbsqyqpac8naxnwqbmfjmrzp-gmic_krita_qt-2.3.6
checking for references to /build in /nix/store/2i1f7ccfwbsqyqpac8naxnwqbmfjmrzp-gmic_krita_qt-2.3.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/2i1f7ccfwbsqyqpac8naxnwqbmfjmrzp-gmic_krita_qt-2.3.6
```
