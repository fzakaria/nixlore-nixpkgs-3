From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul-bin: init at 2.1.1
Date: Sun, 27 Dec 2026 03:06:38 +0000
Message-ID: <607188.c8110470043@nixpkgs.nixlore.dev>
In-Reply-To: <607188@nixpkgs.nixlore.dev>
References: <607188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607188#issuecomment-8110470043
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> purely that binary builds are faster than building in my case

BSL is unfree but redistributable, nixpkgs hydra won't build that, but you can use https://app.cachix.org/cache/nix-community.
