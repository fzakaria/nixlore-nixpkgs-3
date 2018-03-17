From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb-modeswitch-data: 20170205 -> 20170806
Date: Sat, 17 Mar 2018 15:16:03 +0000
Message-ID: <37243.c373927715@nixpkgs.nixlore.dev>
In-Reply-To: <37243@nixpkgs.nixlore.dev>
References: <37243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37243#issuecomment-373927715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37243&attempt_id=ba1d90e2-f155-47ae-8049-6e388637919c)

Attempted: usb-modeswitch-data

Partial log (click to expand)
```
install -d /nix/store/b20vb19gp0jjwvsgr1jki1w0cr21pzmp-usb-modeswitch-data-20170806/etc/usb_modeswitch.d
install -D --mode=644 40-usb_modeswitch.rules /nix/store/b20vb19gp0jjwvsgr1jki1w0cr21pzmp-usb-modeswitch-data-20170806/lib/udev/rules.d/40-usb_modeswitch.rules
install --mode=644 -t /nix/store/b20vb19gp0jjwvsgr1jki1w0cr21pzmp-usb-modeswitch-data-20170806/share/usb_modeswitch ./usb_modeswitch.d/*
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b20vb19gp0jjwvsgr1jki1w0cr21pzmp-usb-modeswitch-data-20170806
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b20vb19gp0jjwvsgr1jki1w0cr21pzmp-usb-modeswitch-data-20170806/lib
patching script interpreter paths in /nix/store/b20vb19gp0jjwvsgr1jki1w0cr21pzmp-usb-modeswitch-data-20170806
checking for references to /build in /nix/store/b20vb19gp0jjwvsgr1jki1w0cr21pzmp-usb-modeswitch-data-20170806...
/nix/store/b20vb19gp0jjwvsgr1jki1w0cr21pzmp-usb-modeswitch-data-20170806
```
