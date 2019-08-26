From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use yarn2nix-moretea
Date: Mon, 26 Aug 2019 18:16:36 +0000
Message-ID: <67514.c524969210@nixpkgs.nixlore.dev>
In-Reply-To: <67514@nixpkgs.nixlore.dev>
References: <67514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67514#issuecomment-524969210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would using `yarn.lock` directly and letting `yarn2nix` generate `yarn.nix` automatically be allowed in nixpkgs? I'm not sure whether it would have an impact on the evaluation time, but it would simplify the maintenance of this package.

It's not possible with Hydra (yet).
