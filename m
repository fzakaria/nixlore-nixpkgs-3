From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Mon, 07 Mar 2016 20:03:12 +0000
Message-ID: <13566.c193425720@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566#issuecomment-193425720
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update of `gogs-derivation.nix` to remove usage of my fork of go2nix and just use `goPackages.go2nix` since #13741, #13564, and #13533 are merged.
