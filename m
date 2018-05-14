From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.17.2 -> 5.18.0
Date: Mon, 14 May 2018 06:29:12 +0000
Message-ID: <40472.c388710301@nixpkgs.nixlore.dev>
In-Reply-To: <40472@nixpkgs.nixlore.dev>
References: <40472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40472#issuecomment-388710301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40472&attempt_id=60ccc7f1-5fef-4e55-95f8-0a5d9d0418d8)

Attempted: osrm-backend

Partial log (click to expand)
```
shrinking /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0/bin/osrm-contract
shrinking /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0/bin/osrm-customize
shrinking /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0/bin/osrm-partition
shrinking /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0/bin/osrm-extract
shrinking /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0/bin/osrm-components
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0/lib  /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0/bin
patching script interpreter paths in /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0
checking for references to /build in /nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0...
/nix/store/9ifqvi6p9jgijhpp2d6wl0vg6nkczbmy-osrm-backend-5.18.0
```
