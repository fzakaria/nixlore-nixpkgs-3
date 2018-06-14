From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.2 -> 1.8.3
Date: Thu, 14 Jun 2018 22:26:50 +0000
Message-ID: <42044.c397457189@nixpkgs.nixlore.dev>
In-Reply-To: <42044@nixpkgs.nixlore.dev>
References: <42044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42044#issuecomment-397457189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42044&attempt_id=7241172c-5e22-408f-a6b5-cb948b522a67)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/86ylz2yk61q3djwpv7kg3ykymbf5vpp0-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/86ylz2yk61q3djwpv7kg3ykymbf5vpp0-libgcrypt-1.8.3-dev
/nix/store/86ylz2yk61q3djwpv7kg3ykymbf5vpp0-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/bkjfiwh7v0gbxfrynvm9xzj2h0xid604-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/86ylz2yk61q3djwpv7kg3ykymbf5vpp0-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/iajzkrn8nimr2j03wmph7yq6ya00qvyf-libgcrypt-1.8.3-info
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/iajzkrn8nimr2j03wmph7yq6ya00qvyf-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/iajzkrn8nimr2j03wmph7yq6ya00qvyf-libgcrypt-1.8.3-info...
/nix/store/km9x4kb9q67rnmniy0dsry90d908k2h4-libgcrypt-1.8.3
```
