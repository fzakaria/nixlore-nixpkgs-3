From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant: copy sample config into output
Date: Fri, 23 Nov 2018 11:37:59 +0000
Message-ID: <50038.c441219474@nixpkgs.nixlore.dev>
In-Reply-To: <50038@nixpkgs.nixlore.dev>
References: <50038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50038#issuecomment-441219474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50038&attempt_id=4fdc7e37-fef4-45a5-b64b-34d960e888e9)

Attempted: wpa_supplicant

Partial log (click to expand)
```
shrinking /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6/sbin/wpa_passphrase
shrinking /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6/sbin/wpa_cli
shrinking /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6/sbin/wpa_supplicant
gzipping man pages under /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6/sbin
patching script interpreter paths in /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6
checking for references to /build in /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6...
moving /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6/sbin/* to /nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6/bin
/nix/store/5i0qw5sbz4m50dv5bv0qviravbg4xlaj-wpa_supplicant-2.6
```
