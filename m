From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.4.2 -> 2.4.3
Date: Fri, 17 Aug 2018 04:06:04 +0000
Message-ID: <45178.c413751800@nixpkgs.nixlore.dev>
In-Reply-To: <45178@nixpkgs.nixlore.dev>
References: <45178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45178#issuecomment-413751800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45178&attempt_id=ce6a64e8-6459-43c4-b03e-f4fcf5025eb1)

Attempted: owncloud-client

Partial log (click to expand)
```
shrinking /nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3/lib64/libowncloudsync.so.2.4.3
shrinking /nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3/lib64/owncloud/libocsync.so.2.4.3
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3/lib64  /nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3/bin
patching script interpreter paths in /nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3
checking for references to /build in /nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3...
moving /nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3/lib64/* to /nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3/lib
postPatchMkspecs
postPatchMkspecs
/nix/store/4hzkf81byfisw4wqvqvz023ldy6kb85y-owncloud-client-2.4.3
```
