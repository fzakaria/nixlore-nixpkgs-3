From: "stavrospapadopoulos" <stavrospapadopoulos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 23 Sep 2019 14:20:27 +0000
Message-ID: <67187.c534120686@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-534120686
X-GitHub-Login: stavrospapadopoulos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I see that in this documentation https://github.com/Intel-HLS/TileDB/wiki/Building-TileDB we can use `-j` to set the number of parallel cores. Is there a corresponding setting here for Nix builds when using `make check`? Because all my other builds use all cores when monitoring htop.

Just a reminder that the correct docs can be found at: https://docs.tiledb.io/en/stable/. The official TileDB repo is https://github.com/TileDB-Inc/TileDB.
