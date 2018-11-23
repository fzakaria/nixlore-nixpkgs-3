From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant: copy sample config into output
Date: Fri, 23 Nov 2018 11:46:42 +0000
Message-ID: <50038.c441221178@nixpkgs.nixlore.dev>
In-Reply-To: <50038@nixpkgs.nixlore.dev>
References: <50038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50038#issuecomment-441221178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50038&attempt_id=b32a4898-a859-4c94-9ce5-25c9a37055ac)

Attempted: wpa_supplicant

Partial log (click to expand)
```
shrinking /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6/sbin/wpa_cli
shrinking /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6/sbin/wpa_supplicant
shrinking /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6/sbin/wpa_passphrase
gzipping man pages under /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6/sbin
patching script interpreter paths in /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6
checking for references to /build in /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6...
moving /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6/sbin/* to /nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6/bin
/nix/store/j32pv9xwbpf2aa49504h6l10vqj91zn3-wpa_supplicant-2.6
```
