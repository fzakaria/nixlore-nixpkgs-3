From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add licenses
Date: Thu, 23 Aug 2018 10:00:02 +0000
Message-ID: <45336.c415361366@nixpkgs.nixlore.dev>
In-Reply-To: <45336@nixpkgs.nixlore.dev>
References: <45336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45336#issuecomment-415361366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45336&attempt_id=9c610cba-bc75-4437-8a51-bb5c01d77984)

Attempted: Fabric, SDL_image, SDL_mixer, Xaw3d, _9pfs, aefs

The following builds were skipped because they don't evaluate on aarch64-linux: aacskeys

Partial log (click to expand)
```
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/kp7dp2w99f8qs0kmvzddyhazxa318bkj-Xaw3d-1.6.3/lib
patching script interpreter paths in /nix/store/kp7dp2w99f8qs0kmvzddyhazxa318bkj-Xaw3d-1.6.3
checking for references to /build in /nix/store/kp7dp2w99f8qs0kmvzddyhazxa318bkj-Xaw3d-1.6.3...
/nix/store/5ilvg2splcrp1krhmmxq2w3gsiqgnd61-python2.7-Fabric-1.13.2
/nix/store/prf72fgaksy4g0kdawwik4203wq36gxr-SDL_image-1.2.12
/nix/store/s56f8hjxiqqjl7x5r3492z56w0dav7v4-SDL_mixer-1.2.12
/nix/store/kp7dp2w99f8qs0kmvzddyhazxa318bkj-Xaw3d-1.6.3
/nix/store/s7n7jlp7gjwsvigm3w3d7p0mvhqddhcy-9pfs-20150918
/nix/store/2irw5r7ayg9fn544l9brry8w9nxawmmz-aefs-0.4pre259-8843b7c
```
