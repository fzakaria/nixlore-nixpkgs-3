From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use yarn2nix-moretea
Date: Mon, 26 Aug 2019 18:03:55 +0000
Message-ID: <67514.c524964442@nixpkgs.nixlore.dev>
In-Reply-To: <67514@nixpkgs.nixlore.dev>
References: <67514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67514#issuecomment-524964442
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would using `yarn.lock` directly and letting `yarn2nix` generate `yarn.nix` automatically be allowed in nixpkgs? I'm not sure whether it would have an impact on the evaluation time, but it would simplify the maintenance of this package.
