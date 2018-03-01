From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: init at 17.11
Date: Thu, 01 Mar 2018 14:17:03 +0000
Message-ID: <36120.c369604912@nixpkgs.nixlore.dev>
In-Reply-To: <36120@nixpkgs.nixlore.dev>
References: <36120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36120#issuecomment-369604912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36120&attempt_id=fe6fb668-42c8-4309-918d-330673901ec4)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z390s732d7vivyqxmvpfhlswg1nk2hrb-mpc-qt-17.11
shrinking /nix/store/z390s732d7vivyqxmvpfhlswg1nk2hrb-mpc-qt-17.11/bin/mpc-qt
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z390s732d7vivyqxmvpfhlswg1nk2hrb-mpc-qt-17.11/bin 
patching script interpreter paths in /nix/store/z390s732d7vivyqxmvpfhlswg1nk2hrb-mpc-qt-17.11
checking for references to /tmp/nix-build-mpc-qt-17.11.drv-0 in /nix/store/z390s732d7vivyqxmvpfhlswg1nk2hrb-mpc-qt-17.11...
postPatchMkspecs
postPatchMkspecs
/nix/store/z390s732d7vivyqxmvpfhlswg1nk2hrb-mpc-qt-17.11
```
