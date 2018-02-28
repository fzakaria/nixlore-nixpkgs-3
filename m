From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift, xarchiver: add hicolor-icon-theme to buildInputs
Date: Wed, 28 Feb 2018 19:57:57 +0000
Message-ID: <36137.r100207034@nixpkgs.nixlore.dev>
In-Reply-To: <36137@nixpkgs.nixlore.dev>
References: <36137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36137#pullrequestreview-100207034
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`find $(nix-build '<nixpkgs>' -A redshift --no-out-link) -name \*.cache | wc -l` returns 0, so I don't think #10370 applies here.
