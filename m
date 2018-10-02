From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.14.50 -> 0.14.51
Date: Tue, 02 Oct 2018 16:44:06 +0000
Message-ID: <47668.c426345773@nixpkgs.nixlore.dev>
In-Reply-To: <47668@nixpkgs.nixlore.dev>
References: <47668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47668#issuecomment-426345773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47668&attempt_id=9cbbcf4f-7aa0-47b5-82b4-b8cd4bae1d0a)

Attempted: syncthing

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1ab2k8qwldm0lx3sh1fscsy3whq859cz-syncthing-0.14.51
shrinking /nix/store/1ab2k8qwldm0lx3sh1fscsy3whq859cz-syncthing-0.14.51/bin/syncthing
gzipping man pages under /nix/store/1ab2k8qwldm0lx3sh1fscsy3whq859cz-syncthing-0.14.51/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ab2k8qwldm0lx3sh1fscsy3whq859cz-syncthing-0.14.51/lib  /nix/store/1ab2k8qwldm0lx3sh1fscsy3whq859cz-syncthing-0.14.51/bin
patching script interpreter paths in /nix/store/1ab2k8qwldm0lx3sh1fscsy3whq859cz-syncthing-0.14.51
checking for references to /build in /nix/store/1ab2k8qwldm0lx3sh1fscsy3whq859cz-syncthing-0.14.51...
/nix/store/1ab2k8qwldm0lx3sh1fscsy3whq859cz-syncthing-0.14.51
```
