From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partclone: add support for various filesystems
Date: Tue, 17 Apr 2018 19:19:23 +0000
Message-ID: <39080.c382110468@nixpkgs.nixlore.dev>
In-Reply-To: <39080@nixpkgs.nixlore.dev>
References: <39080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39080#issuecomment-382110468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39080&attempt_id=00499649-d6d8-4349-b539-127c36376d92)

Attempted: partclone

Partial log (click to expand)
```
shrinking /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11/sbin/partclone.restore
shrinking /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11/sbin/partclone.dd
shrinking /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11/sbin/partclone.info
gzipping man pages under /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11/sbin
patching script interpreter paths in /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11
checking for references to /build in /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11...
moving /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11/sbin/* to /nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11/bin
/nix/store/swxd722615l02rh0lbj64j6wpsq74dx9-partclone-0.3.11
```
