From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: 4.12.2 -> 4.13.0
Date: Sat, 31 Mar 2018 14:10:02 +0000
Message-ID: <38221.c377695678@nixpkgs.nixlore.dev>
In-Reply-To: <38221@nixpkgs.nixlore.dev>
References: <38221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38221#issuecomment-377695678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38221&attempt_id=23f980b0-7ed7-430b-9ab0-320bed90283c)

Attempted: itk

Partial log (click to expand)
```
shrinking /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0/lib/libitkv3p_netlib-4.13.so.1
shrinking /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0/lib/libitknetlib-4.13.so.1
shrinking /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0/lib/libitkvcl-4.13.so.1
shrinking /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0/lib/libitksys-4.13.so.1
shrinking /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0/lib/libitkdouble-conversion-4.13.so.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0/lib  /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0/bin
patching script interpreter paths in /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0
checking for references to /build in /nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0...
/nix/store/f9q89d5pfg716d2xpxg7c52hbcmqa2k8-itk-4.13.0
```
