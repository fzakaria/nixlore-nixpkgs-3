From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.clang_complete: fix path to libclang.so
Date: Sat, 20 Oct 2018 15:04:30 +0000
Message-ID: <48750.c431589359@nixpkgs.nixlore.dev>
In-Reply-To: <48750@nixpkgs.nixlore.dev>
References: <48750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48750#issuecomment-431589359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48750&attempt_id=789dd64d-a665-4d40-9ed8-fef6a0234c01)

Attempted: vimPlugins.clang_complete

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kn3aa32adr53q8dq3yvm1zm59j33s2v1-vimplugin-clang_complete-2018-09-19
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kn3aa32adr53q8dq3yvm1zm59j33s2v1-vimplugin-clang_complete-2018-09-19
checking for references to /build in /nix/store/kn3aa32adr53q8dq3yvm1zm59j33s2v1-vimplugin-clang_complete-2018-09-19...
/nix/store/kn3aa32adr53q8dq3yvm1zm59j33s2v1-vimplugin-clang_complete-2018-09-19
```
