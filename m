From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell uses hobbled bash in user PATH
Date: Wed, 07 Jun 2017 08:19:20 +0000
Message-ID: <26427.c306724595@nixpkgs.nixlore.dev>
In-Reply-To: <26427@nixpkgs.nixlore.dev>
References: <26427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26427#issuecomment-306724595
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, of course you should be able to get a fully-functional bash by adding `bashInteractive` to the environment — I think it should take priority over stdenv's bash.
