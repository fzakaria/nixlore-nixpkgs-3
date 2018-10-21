From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.clang_complete: fix path to libclang.so (backport)
Date: Sun, 21 Oct 2018 13:31:10 +0000
Message-ID: <48779.c431668975@nixpkgs.nixlore.dev>
In-Reply-To: <48779@nixpkgs.nixlore.dev>
References: <48779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48779#issuecomment-431668975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48779&attempt_id=651ed5a9-14c8-40d7-8b21-42fbe74b2756)

Attempted: vimPlugins.clang_complete

Partial log (click to expand)
```
patching sources
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sjjwnyc1hzfb2qvln0v3awfchdccs71y-vimplugin-clang_complete-2018-01-18
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sjjwnyc1hzfb2qvln0v3awfchdccs71y-vimplugin-clang_complete-2018-01-18
checking for references to /build in /nix/store/sjjwnyc1hzfb2qvln0v3awfchdccs71y-vimplugin-clang_complete-2018-01-18...
/nix/store/sjjwnyc1hzfb2qvln0v3awfchdccs71y-vimplugin-clang_complete-2018-01-18
```
