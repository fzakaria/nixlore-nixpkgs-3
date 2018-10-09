From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.50 -> 0.6.54
Date: Tue, 09 Oct 2018 22:23:12 +0000
Message-ID: <48112.c428373766@nixpkgs.nixlore.dev>
In-Reply-To: <48112@nixpkgs.nixlore.dev>
References: <48112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48112#issuecomment-428373766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48112&attempt_id=39298541-60ee-48a4-9bdf-47e47478d38b)

Attempted: lightdm

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0/lib  /nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0/libexec  /nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0/bin  /nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0/sbin
patching script interpreter paths in /nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0
checking for references to /build in /nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0...
moving /nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0/sbin/* to /nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/k7bmf0mp0zxrj6pgnshwvxsd110c15p2-lightdm-1.28.0-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k7bmf0mp0zxrj6pgnshwvxsd110c15p2-lightdm-1.28.0-dev/lib
patching script interpreter paths in /nix/store/k7bmf0mp0zxrj6pgnshwvxsd110c15p2-lightdm-1.28.0-dev
checking for references to /build in /nix/store/k7bmf0mp0zxrj6pgnshwvxsd110c15p2-lightdm-1.28.0-dev...
/nix/store/gri5isi594c5fdgad85khwgpvkh5rwb9-lightdm-1.28.0
```
