From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: Drop 4_x release
Date: Tue, 27 Feb 2018 08:17:38 +0000
Message-ID: <35309.c368782724@nixpkgs.nixlore.dev>
In-Reply-To: <35309@nixpkgs.nixlore.dev>
References: <35309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35309#issuecomment-368782724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35309&attempt_id=349f7a98-cae4-400f-bf85-3df2ce9fe76c)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8izpzvflj7p0xxy7jb4vg3gqyzfgxpd2-nixui-0.2.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8izpzvflj7p0xxy7jb4vg3gqyzfgxpd2-nixui-0.2.1/bin 
patching script interpreter paths in /nix/store/8izpzvflj7p0xxy7jb4vg3gqyzfgxpd2-nixui-0.2.1
checking for references to /tmp/nix-build-nixui-0.2.1.drv-0 in /nix/store/8izpzvflj7p0xxy7jb4vg3gqyzfgxpd2-nixui-0.2.1...
/nix/store/8izpzvflj7p0xxy7jb4vg3gqyzfgxpd2-nixui-0.2.1
/nix/store/wdd4ma2x1dz36wc08g78n536glzv075q-nodejs-6.13.0
/nix/store/ni0988ksbvv96l74cslddm8yylpl2pih-opa-4310
```
