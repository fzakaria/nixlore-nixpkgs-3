From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 0.12.0 -> 0.12.1
Date: Thu, 04 Oct 2018 19:57:22 +0000
Message-ID: <47870.c427149191@nixpkgs.nixlore.dev>
In-Reply-To: <47870@nixpkgs.nixlore.dev>
References: <47870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47870#issuecomment-427149191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47870&attempt_id=973900d1-49da-4168-9428-3b72cfd59a69)

Attempted: gnome3.gnome-session

Partial log (click to expand)
```
shrinking /nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1/libexec/gnome-session-failed
shrinking /nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1/libexec/gnome-session-binary
gzipping man pages under /nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1/libexec  /nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1/bin
patching script interpreter paths in /nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1
/nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1/bin/.gnome-session-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1/bin/gnome-session-custom-session: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1...
/nix/store/wxzimxj1j6c5k0243wrbwijn7xphp4hb-gnome-session-3.28.1
```
