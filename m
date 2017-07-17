From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Mon, 17 Jul 2017 08:22:12 +0000
Message-ID: <26580.c315693432@nixpkgs.nixlore.dev>
In-Reply-To: <26580@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#issuecomment-315693432
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem. It can be hard, especially in the beginning, to see what's all happening. Just check with `$ nix-store -qR $(nix-build -A python.pkgs.Theano)` what it needs during run-time and 
`$ nix-store -qR $(nix-instantiate -A python.pkgs.Theano)` during build-time.
