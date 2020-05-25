From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Mon, 25 May 2020 00:10:05 +0000
Message-ID: <83111.c633320796@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-633320796
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased again to fix a dangling commit hash reference in a commit message and slightly refactor `h2o_filecache_in_nix_store`.

@ofborg test caddy2-etag h2o-etag
