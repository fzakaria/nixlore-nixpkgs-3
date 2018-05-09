From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.3.4 -> 2.4.1
Date: Wed, 09 May 2018 19:37:57 +0000
Message-ID: <39566.c387851735@nixpkgs.nixlore.dev>
In-Reply-To: <39566@nixpkgs.nixlore.dev>
References: <39566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39566#issuecomment-387851735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39566&attempt_id=1aae40ce-595a-4908-aba6-6e5be353f123)

Attempted: owncloud-client

Partial log (click to expand)
```
shrinking /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1/lib64/libowncloudsync.so.2.4.1
shrinking /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1/bin/owncloud
shrinking /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1/bin/owncloudcmd
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1/lib64  /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1/bin
patching script interpreter paths in /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1
checking for references to /build in /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1...
moving /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1/lib64/* to /nix/store/67i3mp5l9v8bs1w1bngvap7a2c0z9l5c-owncloud-client-2.4.1/lib
postPatchMkspecs
postPatchMkspecs
```
