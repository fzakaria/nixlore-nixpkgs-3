From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.7.2 -> 1.7.4
Date: Wed, 08 Aug 2018 21:14:56 +0000
Message-ID: <44732.c411554754@nixpkgs.nixlore.dev>
In-Reply-To: <44732@nixpkgs.nixlore.dev>
References: <44732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44732#issuecomment-411554754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44732&attempt_id=8783e1be-7582-4c64-b282-531bb363cce3)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4/bin/dhtchat
shrinking /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4/bin/dhtscanner
shrinking /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4/bin/dhtnode
shrinking /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4/lib  /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4/bin 
patching script interpreter paths in /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4
checking for references to /tmp/nix-build-opendht-1.7.4.drv-0 in /nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4...
/nix/store/2afc4fzg493cf6lvb0v2r60z2vbpnqfp-opendht-1.7.4
```
