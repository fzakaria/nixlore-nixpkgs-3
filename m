From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix build is unusable
Date: Mon, 11 Jun 2018 03:35:58 +0000
Message-ID: <36489.c396113707@nixpkgs.nixlore.dev>
In-Reply-To: <36489@nixpkgs.nixlore.dev>
References: <36489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36489#issuecomment-396113707
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah `nix build --no-link` is usable again if you apply [this patch from this pull request](https://github.com/NixOS/nix/pull/1647) from last year; otherwise it's probably best to just stick to `nix-build` for now.
