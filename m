From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard: 0.7.2 -> 0.7.4
Date: Fri, 13 Jul 2018 02:12:15 +0000
Message-ID: <43454.c404704414@nixpkgs.nixlore.dev>
In-Reply-To: <43454@nixpkgs.nixlore.dev>
References: <43454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43454#issuecomment-404704414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43454&attempt_id=ff424363-5c2e-4028-8896-4ef05b4e5156)

Attempted: usbguard

Partial log (click to expand)
```
shrinking /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4/sbin/usbguard-daemon
shrinking /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4/sbin/usbguard-dbus
shrinking /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4/lib/libusbguard.so.0.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4/lib  /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4/bin  /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4/sbin 
patching script interpreter paths in /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4
checking for references to /tmp/nix-build-usbguard-0.7.4.drv-0 in /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4...
moving /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4/sbin/* to /nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4/bin
postPatchMkspecs
/nix/store/5fzmv6ba31gcgzch8m38y13ngcbipz9c-usbguard-0.7.4
```
