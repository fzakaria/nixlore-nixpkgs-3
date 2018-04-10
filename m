From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs{Stable,Unstable}: Enospec fix
Date: Tue, 10 Apr 2018 05:56:29 +0000
Message-ID: <38672.c379982826@nixpkgs.nixlore.dev>
In-Reply-To: <38672@nixpkgs.nixlore.dev>
References: <38672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38672#issuecomment-379982826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38672&attempt_id=0a3dcad4-40f8-4fb0-9057-15a192c44a52)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.zfs

Partial log (click to expand)
```
Cannot nix-instantiate `tests.zfs' because:
error: attribute 'zfs' in selection path 'tests.zfs' not found

```
