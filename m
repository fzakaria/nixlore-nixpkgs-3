From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.clang_complete: fix path to libclang.so
Date: Sat, 20 Oct 2018 15:04:26 +0000
Message-ID: <48750.c431589354@nixpkgs.nixlore.dev>
In-Reply-To: <48750@nixpkgs.nixlore.dev>
References: <48750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48750#issuecomment-431589354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48750&attempt_id=0acdcefe-35a4-4e25-b689-f4dcfd445002)

Attempted: vimPlugins.clang_complete

Partial log (click to expand)
```
patching sources
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yazf4w9k2jfh03qq5pi74g99q66i19xd-vimplugin-clang_complete-2018-09-19
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yazf4w9k2jfh03qq5pi74g99q66i19xd-vimplugin-clang_complete-2018-09-19
checking for references to /build in /nix/store/yazf4w9k2jfh03qq5pi74g99q66i19xd-vimplugin-clang_complete-2018-09-19...
/nix/store/yazf4w9k2jfh03qq5pi74g99q66i19xd-vimplugin-clang_complete-2018-09-19
```
