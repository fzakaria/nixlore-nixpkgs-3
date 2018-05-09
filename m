From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.3.4 -> 2.4.1
Date: Wed, 09 May 2018 19:40:33 +0000
Message-ID: <39566.c387852333@nixpkgs.nixlore.dev>
In-Reply-To: <39566@nixpkgs.nixlore.dev>
References: <39566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39566#issuecomment-387852333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39566&attempt_id=4736a718-936e-49e6-9422-fae5d153614c)

Attempted: owncloud-client

Partial log (click to expand)
```
shrinking /nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1/lib64/libowncloudsync.so.2.4.1
shrinking /nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1/lib64/owncloud/libocsync.so.2.4.1
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1/lib64  /nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1/bin
patching script interpreter paths in /nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1
checking for references to /build in /nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1...
moving /nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1/lib64/* to /nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1/lib
postPatchMkspecs
postPatchMkspecs
/nix/store/cngv6j2vk8q4pm423ads8p8i4rrchghb-owncloud-client-2.4.1
```
