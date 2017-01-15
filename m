From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kubernetes: 1.4.6 -> 1.5.1
Date: Sun, 15 Jan 2017 02:41:44 +0000
Message-ID: <21125.c272669377@nixpkgs.nixlore.dev>
In-Reply-To: <21125@nixpkgs.nixlore.dev>
References: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125#issuecomment-272669377
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem and fixed it in https://github.com/NixOS/nixpkgs/pull/21125/commits/a39ac2002753c966ee64dd95dcf20f4460f7e1db

Tested with `nix-build nixos/tests/kubernetes.nix -A trivial`

@offlinehacker if you're OK with these changes, I'll squash this to one commit.
