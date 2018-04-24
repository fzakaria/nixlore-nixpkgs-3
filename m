From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.16.4 -> 5.17.2
Date: Tue, 24 Apr 2018 17:39:25 +0000
Message-ID: <39411.c384018460@nixpkgs.nixlore.dev>
In-Reply-To: <39411@nixpkgs.nixlore.dev>
References: <39411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39411#issuecomment-384018460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39411&attempt_id=a4bc0c3b-904f-4215-9c93-f7750cff280f)

Attempted: osrm-backend

Partial log (click to expand)
```
shrinking /nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2/bin/osrm-customize
shrinking /nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2/bin/osrm-partition
shrinking /nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2/bin/osrm-extract
shrinking /nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2/bin/osrm-components
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2/lib  /nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2/bin
patching script interpreter paths in /nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2
head: write error: Broken pipe
checking for references to /build in /nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2...
/nix/store/0cq7z1wl1p4rmw446dpg9347bhfdc11f-osrm-backend-5.17.2
```
