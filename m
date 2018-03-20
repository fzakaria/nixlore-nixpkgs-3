From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-cash: 3.1.2 -> 3.1.6
Date: Tue, 20 Mar 2018 08:33:07 +0000
Message-ID: <37419.c374514872@nixpkgs.nixlore.dev>
In-Reply-To: <37419@nixpkgs.nixlore.dev>
References: <37419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37419#issuecomment-374514872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37419&attempt_id=7665ec5f-625b-480d-a4f6-cc45447bc658)

Attempted: electron-cash

Partial log (click to expand)
```
Installing collected packages: Electron-Cash
Successfully installed Electron-Cash-3.1.6
/tmp/nix-build-electron-cash-3.1.6.drv-0/Electron Cash-3.1.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/295wzbxx37f48rnv1cjq7nsfs5ffnpxv-electron-cash-3.1.6
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/295wzbxx37f48rnv1cjq7nsfs5ffnpxv-electron-cash-3.1.6/lib  /nix/store/295wzbxx37f48rnv1cjq7nsfs5ffnpxv-electron-cash-3.1.6/bin
patching script interpreter paths in /nix/store/295wzbxx37f48rnv1cjq7nsfs5ffnpxv-electron-cash-3.1.6
checking for references to /tmp/nix-build-electron-cash-3.1.6.drv-0 in /nix/store/295wzbxx37f48rnv1cjq7nsfs5ffnpxv-electron-cash-3.1.6...
wrapping `/nix/store/295wzbxx37f48rnv1cjq7nsfs5ffnpxv-electron-cash-3.1.6/bin/electron-cash'...
```
