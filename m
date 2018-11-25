From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Sun, 25 Nov 2018 21:06:17 +0000
Message-ID: <51044.c441473221@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-441473221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51044&attempt_id=1879a13f-3814-4e10-a075-055e62962300)

Attempted: nextcloud-client

Partial log (click to expand)
```
shrinking /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0/lib64/nextcloud/libocsync.so.2.5.0
shrinking /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0/bin/.nextcloud-wrapped
shrinking /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0/bin/nextcloudcmd
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0/lib64  /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0/bin
patching script interpreter paths in /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0
checking for references to /build in /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0...
moving /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0/lib64/* to /nix/store/1acxgwj0jiyi0b6wwygx5akl5y2m68bi-nextcloud-client-2.5.0/lib
postPatchMkspecs
postPatchMkspecs
```
