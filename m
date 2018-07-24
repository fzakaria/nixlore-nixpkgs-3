From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Tue, 24 Jul 2018 22:18:45 +0000
Message-ID: <44037.c407570504@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-407570504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=c7f508ea-deb4-4ae1-b928-0929627bf58e)

Attempted: networkmanagerapplet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j1g1kn76sbmx79md1k9rcns6fx4x87mc-network-manager-applet-1.8.14-dev
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j1g1kn76sbmx79md1k9rcns6fx4x87mc-network-manager-applet-1.8.14-dev/lib
patching script interpreter paths in /nix/store/j1g1kn76sbmx79md1k9rcns6fx4x87mc-network-manager-applet-1.8.14-dev
checking for references to /build in /nix/store/j1g1kn76sbmx79md1k9rcns6fx4x87mc-network-manager-applet-1.8.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/36cwb6pssykxm6hd82bkzkdddyw21fxy-network-manager-applet-1.8.14-devdoc
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/36cwb6pssykxm6hd82bkzkdddyw21fxy-network-manager-applet-1.8.14-devdoc
checking for references to /build in /nix/store/36cwb6pssykxm6hd82bkzkdddyw21fxy-network-manager-applet-1.8.14-devdoc...
/nix/store/3p2xm8lddvs8pdbdfnnxm4rsrwqp4vj2-network-manager-applet-1.8.14
```
