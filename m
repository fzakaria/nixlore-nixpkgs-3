From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-chrome, treewide: fix patchelf usages to not crash constantly, patchelf as native
Date: Fri, 28 Sep 2018 17:42:49 +0000
Message-ID: <47444.c425513060@nixpkgs.nixlore.dev>
In-Reply-To: <47444@nixpkgs.nixlore.dev>
References: <47444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47444#issuecomment-425513060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47444&attempt_id=5d3f4a73-d993-433a-8bfd-5fe48cba5fc3)

Attempted: virtualbox

Partial log (click to expand)
```
patchelf: wrong ELF type
patchelf: wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/7bmm92big7jq83lic91agkjyqraiac0h-virtualbox-5.2.14-modsrc
shrinking RPATHs of ELF executables and libraries in /nix/store/7bmm92big7jq83lic91agkjyqraiac0h-virtualbox-5.2.14-modsrc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7bmm92big7jq83lic91agkjyqraiac0h-virtualbox-5.2.14-modsrc
/nix/store/7bmm92big7jq83lic91agkjyqraiac0h-virtualbox-5.2.14-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/7bmm92big7jq83lic91agkjyqraiac0h-virtualbox-5.2.14-modsrc...
postPatchMkspecs
/nix/store/84grqvy1b7mja0750578bhc6nma27vph-virtualbox-5.2.14
```
