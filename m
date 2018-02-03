From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.18 -> 2.42.0
Date: Sat, 03 Feb 2018 19:11:14 +0000
Message-ID: <34083.c362845895@nixpkgs.nixlore.dev>
In-Reply-To: <34083@nixpkgs.nixlore.dev>
References: <34083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34083#issuecomment-362845895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34083&attempt_id=62c8074c-7c4a-4f88-9935-6818ae817fd4)

Partial log (click to expand)
```
   Compiling ascii-canvas v1.0.0
   Compiling glib v0.4.0
   Compiling regex v0.2.3
   Compiling pango v0.3.0
   Compiling cssparser-macros v0.3.0
   Compiling cssparser v0.18.2
   Compiling docopt v0.7.0
   Compiling lalrpop-snap v0.13.1
building of '/nix/store/hdzvdmr37bgk4hw7xz0s6azkqq6w79mb-librsvg-2.42.0.drv' timed out after 3200 seconds
error: build of '/nix/store/hdzvdmr37bgk4hw7xz0s6azkqq6w79mb-librsvg-2.42.0.drv' failed
```
