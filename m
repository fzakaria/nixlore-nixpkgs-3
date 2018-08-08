From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.3 -> 1.14.4
Date: Wed, 08 Aug 2018 07:04:03 +0000
Message-ID: <44671.c411307783@nixpkgs.nixlore.dev>
In-Reply-To: <44671@nixpkgs.nixlore.dev>
References: <44671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44671#issuecomment-411307783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44671&attempt_id=47bc759c-ed2e-4453-9c73-28603a0ddb9e)

Attempted: wesnoth

Partial log (click to expand)
```
-- Installing: /nix/store/5m83vr0p6wv7vmdlmd4srh7m3gna733s-wesnoth-1.14.4/share/wesnoth/data/core/images/terrain/castle/snowy/keep-convex-r.png
-- Installing: /nix/store/5m83vr0p6wv7vmdlmd4srh7m3gna733s-wesnoth-1.14.4/share/wesnoth/data/core/images/terrain/castle/snowy/keep-convex-l.png
-- Installing: /nix/store/5m83vr0p6wv7vmdlmd4srh7m3gna733s-wesnoth-1.14.4/share/wesnoth/data/core/images/terrain/castle/snowy/keep-convex-br.png
-- Installing: /nix/store/5m83vr0p6wv7vmdlmd4srh7m3gna733s-wesnoth-1.14.4/share/wesnoth/data/core/images/terrain/castle/snowy/keep-convex-bl.png
-- Installing: /nix/store/5m83vr0p6wv7vmdlmd4srh7m3gna733s-wesnoth-1.14.4/share/wesnoth/data/core/images/terrain/castle/snowy/keep-concave-tr.png
-- Installing: /nix/store/5m83vr0p6wv7vmdlmd4srh7m3gna733s-wesnoth-1.14.4/share/wesnoth/data/core/images/terrain/castle/snowy/keep-concave-tl.png
-- Installing: /nix/store/5m83vr0p6wv7vmdlmd4srh7m3gna733s-wesnoth-1.14.4/share/wesnoth/data/core/images/terrain/castle/snowy/keep-concave-r.png
-- Installing: /nix/store/5m83vr0p6wv7vmdlmd4srh7m3gna733s-wesnoth-1.14.4/share/wesnoth/data/core/images/terrain/castle/snowy/keep-concave-l.png
building of '/nix/store/rm1js8jazknn2llcww1zj0vapy1a0ci0-wesnoth-1.14.4.drv' timed out after 3600 seconds
error: build of '/nix/store/rm1js8jazknn2llcww1zj0vapy1a0ci0-wesnoth-1.14.4.drv' failed
```
