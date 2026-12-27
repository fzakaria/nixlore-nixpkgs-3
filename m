From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] inTreeCargoUpdater: init, use for Rust packages with in-tree source
Date: Sun, 27 Dec 2026 10:32:20 +0000
Message-ID: <607971.rc5065785640@nixpkgs.nixlore.dev>
In-Reply-To: <607971.rc5065771544@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev> <607971.rc5065771544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971#discussion_r5065785640
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227103220.RR7YREIqodA1J1u1AImjEklVT58krtgsfoH8Iut7GKo@z>

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1128,6 +1128,22 @@ Similar to `gitUpdater`, but updates the `rev` and `version` attribute per [Nixp
> 
> +#### `inTreeCargoUpdater`
> +
> +Used for Rust packages whose source lives in Nixpkgs.

Yeah I merged a bunch of those and they are what made me remember this issue again.
