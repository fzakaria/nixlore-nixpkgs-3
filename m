From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.16.4 -> 5.17.2
Date: Tue, 24 Apr 2018 17:35:50 +0000
Message-ID: <39411.c384017339@nixpkgs.nixlore.dev>
In-Reply-To: <39411@nixpkgs.nixlore.dev>
References: <39411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39411#issuecomment-384017339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39411&attempt_id=6dcf46af-0275-4777-942b-927cab48f268)

Attempted: osrm-backend

Partial log (click to expand)
```
shrinking /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2/bin/osrm-partition
shrinking /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2/bin/osrm-customize
shrinking /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2/bin/osrm-contract
shrinking /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2/bin/osrm-datastore
shrinking /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2/bin/osrm-routed
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2/lib  /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2/bin
patching script interpreter paths in /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2
checking for references to /build in /nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2...
/nix/store/y0779ksgxhvysi6ha717axl7v06grmar-osrm-backend-5.17.2
```
