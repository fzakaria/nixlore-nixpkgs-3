From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircdHybrid: 8.2.22 -> 8.2.24
Date: Fri, 20 Apr 2018 11:25:11 +0000
Message-ID: <39221.c383066979@nixpkgs.nixlore.dev>
In-Reply-To: <39221@nixpkgs.nixlore.dev>
References: <39221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39221#issuecomment-383066979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39221&attempt_id=70e66437-a3d9-4ba9-b8eb-54b469736575)

Attempted: ircdHybrid

Partial log (click to expand)
```
shrinking /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24/lib/ircd-hybrid/modules/autoload/m_who.so
shrinking /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24/lib/ircd-hybrid/modules/autoload/m_whois.so
shrinking /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24/lib/ircd-hybrid/modules/autoload/m_whowas.so
shrinking /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24/lib/ircd-hybrid/modules/autoload/m_xline.so
gzipping man pages under /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24/lib  /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24/bin
patching script interpreter paths in /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24
checking for references to /build in /nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24...
/nix/store/ggb89l411451a7f99590qx4l374kjgbr-ircd-hybrid-8.2.24
```
