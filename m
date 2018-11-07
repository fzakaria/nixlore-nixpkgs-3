From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Wed, 07 Nov 2018 08:16:08 +0000
Message-ID: <49429.c436540457@nixpkgs.nixlore.dev>
In-Reply-To: <49429@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#issuecomment-436540457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49429&attempt_id=575132bc-2f80-4dbb-9f70-a6f467a78507)

Attempted: protozero, libosmium, osmium-tool

Partial log (click to expand)
```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/5vffbd033b5h55v4hjyd24wlv8f0zn4f-osmium-tool-1.9.1/bin/osmium
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vffbd033b5h55v4hjyd24wlv8f0zn4f-osmium-tool-1.9.1/bin
patching script interpreter paths in /nix/store/5vffbd033b5h55v4hjyd24wlv8f0zn4f-osmium-tool-1.9.1
/nix/store/p10bw1ql36jyrglw8drf7y3rsphwi6ms-protozero-1.6.3
/nix/store/7l78jpw9vrr7kqg4ld6a6p4zzh9lia3s-libosmium-2.14.2
/nix/store/5vffbd033b5h55v4hjyd24wlv8f0zn4f-osmium-tool-1.9.1
```
