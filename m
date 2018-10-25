From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Thu, 25 Oct 2018 18:03:45 +0000
Message-ID: <48927.c433149516@nixpkgs.nixlore.dev>
In-Reply-To: <48927@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#issuecomment-433149516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48927&attempt_id=5e4c54bf-3c0e-4091-85e9-b004a5b7e6a8)

Attempted: signify

Partial log (click to expand)
```
install -m 644 -t /nix/store/xbmdbi2yfgwihf9z0ia511wbkmap8adi-signify-24/share/man/man1 signify.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xbmdbi2yfgwihf9z0ia511wbkmap8adi-signify-24
shrinking /nix/store/xbmdbi2yfgwihf9z0ia511wbkmap8adi-signify-24/bin/signify
gzipping man pages under /nix/store/xbmdbi2yfgwihf9z0ia511wbkmap8adi-signify-24/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbmdbi2yfgwihf9z0ia511wbkmap8adi-signify-24/bin
patching script interpreter paths in /nix/store/xbmdbi2yfgwihf9z0ia511wbkmap8adi-signify-24
checking for references to /build in /nix/store/xbmdbi2yfgwihf9z0ia511wbkmap8adi-signify-24...
/nix/store/xbmdbi2yfgwihf9z0ia511wbkmap8adi-signify-24
```
