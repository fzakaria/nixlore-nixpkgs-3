From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbguard: 0.7.0 -> 0.7.2
Date: Wed, 28 Feb 2018 20:29:19 +0000
Message-ID: <35892.c369372203@nixpkgs.nixlore.dev>
In-Reply-To: <35892@nixpkgs.nixlore.dev>
References: <35892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35892#issuecomment-369372203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35892&attempt_id=e04855e1-d5e1-42c5-8380-75de4808b62f)

Partial log (click to expand)
```
shrinking /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2/sbin/usbguard-dbus
/nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2
shrinking /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2/lib/libusbguard.so.0.0.0
gzipping man pages under /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2/lib  /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2/bin  /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2/sbin 
patching script interpreter paths in /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2
checking for references to /tmp/nix-build-usbguard-0.7.2.drv-0 in /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2...
moving /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2/sbin/* to /nix/store/q76lg56lpxvkfza4vpwvj5a6hzf160sz-usbguard-0.7.2/bin
postPatchMkspecs
```
