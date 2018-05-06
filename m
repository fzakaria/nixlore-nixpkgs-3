From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.1 -> 0.2
Date: Sun, 06 May 2018 18:22:17 +0000
Message-ID: <40035.c386900924@nixpkgs.nixlore.dev>
In-Reply-To: <40035@nixpkgs.nixlore.dev>
References: <40035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40035#issuecomment-386900924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40035&attempt_id=ae865d84-90a1-4304-890b-569639f75779)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2/bin/wps-push-button'...
shrinking RPATHs of ELF executables and libraries in /nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2
shrinking /nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2/bin/iwctl
shrinking /nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2/bin/iwmon
shrinking /nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2/libexec/iwd
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2/libexec  /nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2/bin
patching script interpreter paths in /nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2
checking for references to /build in /nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2...
/nix/store/12ch3v7fwhysz5qrb62j55nj6a54yasl-iwd-0.2
```
