From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: separate "essential" overrides from version overrides
Date: Mon, 23 Jan 2017 20:13:46 +0000
Message-ID: <22052.c274603428@nixpkgs.nixlore.dev>
In-Reply-To: <22052@nixpkgs.nixlore.dev>
References: <22052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22052#issuecomment-274603428
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's a good idea in principle. I'm not fond of the name `configuration-hackage.nix` because it offers no clue as for what the difference is between it and `configuration-common.nix`. This distinction will work in practice only if contributors "get it", so IMHO it's import to have clear documentation, guidelines, and names.
