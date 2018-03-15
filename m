From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: 5.15.0 -> 5.16.3
Date: Thu, 15 Mar 2018 06:45:31 +0000
Message-ID: <37072.c373277233@nixpkgs.nixlore.dev>
In-Reply-To: <37072@nixpkgs.nixlore.dev>
References: <37072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37072#issuecomment-373277233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37072&attempt_id=fafbe47e-0e9b-48d2-bf85-c2341a5a4936)

Attempted: osrm-backend

Partial log (click to expand)
```
shrinking /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3/bin/osrm-contract
shrinking /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3/bin/osrm-customize
shrinking /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3/bin/osrm-partition
shrinking /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3/bin/osrm-extract
shrinking /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3/bin/osrm-components
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3/lib  /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3/bin
patching script interpreter paths in /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3
checking for references to /build in /nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3...
/nix/store/90p0qb6vrlblck14y3zyz5x1fxkc6276-osrm-backend-5.16.3
```
