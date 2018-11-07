From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.2.2 -> 2.3.1
Date: Wed, 07 Nov 2018 13:05:36 +0000
Message-ID: <49631.c436616306@nixpkgs.nixlore.dev>
In-Reply-To: <49631@nixpkgs.nixlore.dev>
References: <49631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49631#issuecomment-436616306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49631&attempt_id=484c4246-b7d7-4beb-ad75-4c9187ab25fb)

Attempted: oidentd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1
shrinking /nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1/sbin/oidentd
gzipping man pages under /nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1/sbin
patching script interpreter paths in /nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1
checking for references to /build in /nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1...
moving /nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1/sbin/* to /nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1/bin
/nix/store/qqa4azych1l74c1xvrvr4zls4fagx96m-oidentd-2.3.1
```
