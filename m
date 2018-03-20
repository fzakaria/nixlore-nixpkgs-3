From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 1.8.2 -> 1.8.4
Date: Tue, 20 Mar 2018 08:35:46 +0000
Message-ID: <37418.c374515508@nixpkgs.nixlore.dev>
In-Reply-To: <37418@nixpkgs.nixlore.dev>
References: <37418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37418#issuecomment-374515508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37418&attempt_id=66f9a9c1-58ca-4e07-a899-52ab79d9b09f)

Attempted: electron

Partial log (click to expand)
```
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/mmgifbk2rv7w97srr1jxnly9ivny4fsf-nss-3.35/bin to /nix/store/h1dy7973khal2an0khfsv1vz0rqj7ndi-nss-3.35-tools/bin
rmdir: failed to remove '/nix/store/mmgifbk2rv7w97srr1jxnly9ivny4fsf-nss-3.35': Directory not empty
Moving /nix/store/h1dy7973khal2an0khfsv1vz0rqj7ndi-nss-3.35-tools/bin/nss-config to /nix/store/s8mii9wxy2s8zbacwjj7dg6y0agkx39p-nss-3.35-dev/bin/nss-config
rmdir: failed to remove '/nix/store/h1dy7973khal2an0khfsv1vz0rqj7ndi-nss-3.35-tools/bin': Directory not empty
Moving /nix/store/mmgifbk2rv7w97srr1jxnly9ivny4fsf-nss-3.35/lib/libcrmf.a to /nix/store/s8mii9wxy2s8zbacwjj7dg6y0agkx39p-nss-3.35-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/mmgifbk2rv7w97srr1jxnly9ivny4fsf-nss-3.35/lib': Directory not empty
cannot build derivation '/nix/store/0b1vaixlc436jk8hr1qc9r76izf7mvfx-electron-1.8.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0b1vaixlc436jk8hr1qc9r76izf7mvfx-electron-1.8.4.drv' failed
```
