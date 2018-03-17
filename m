From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb-modeswitch-data: 20170205 -> 20170806
Date: Sat, 17 Mar 2018 12:34:08 +0000
Message-ID: <37243.c373916789@nixpkgs.nixlore.dev>
In-Reply-To: <37243@nixpkgs.nixlore.dev>
References: <37243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37243#issuecomment-373916789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37243&attempt_id=a1de2fe5-439d-4c86-9e16-9ec9259883f3)

Attempted: usb-modeswitch-data

Partial log (click to expand)
```
install -d /nix/store/9bwhwdjhsx3w7bvw9r8147k7ma2sjsa2-usb-modeswitch-data-20170806/etc/usb_modeswitch.d
install -D --mode=644 40-usb_modeswitch.rules /nix/store/9bwhwdjhsx3w7bvw9r8147k7ma2sjsa2-usb-modeswitch-data-20170806/lib/udev/rules.d/40-usb_modeswitch.rules
install --mode=644 -t /nix/store/9bwhwdjhsx3w7bvw9r8147k7ma2sjsa2-usb-modeswitch-data-20170806/share/usb_modeswitch ./usb_modeswitch.d/*
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9bwhwdjhsx3w7bvw9r8147k7ma2sjsa2-usb-modeswitch-data-20170806
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bwhwdjhsx3w7bvw9r8147k7ma2sjsa2-usb-modeswitch-data-20170806/lib
patching script interpreter paths in /nix/store/9bwhwdjhsx3w7bvw9r8147k7ma2sjsa2-usb-modeswitch-data-20170806
checking for references to /build in /nix/store/9bwhwdjhsx3w7bvw9r8147k7ma2sjsa2-usb-modeswitch-data-20170806...
/nix/store/9bwhwdjhsx3w7bvw9r8147k7ma2sjsa2-usb-modeswitch-data-20170806
```
