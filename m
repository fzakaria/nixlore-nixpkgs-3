From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clashes between Python 2 and Python 3 packages in `nix-shell`
Date: Sun, 17 Sep 2017 15:20:18 +0000
Message-ID: <29496.c330056154@nixpkgs.nixlore.dev>
In-Reply-To: <29496@nixpkgs.nixlore.dev>
References: <29496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29496#issuecomment-330056154
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, using `python.withPackages` solved the issue! However I don't see it that clear from reading the documentation and indeed there are examples suggesting the "wrong" way: https://nixos.org/nix/manual/#use-as-a-interpreter
Anyways, since there is a way to solve this, should I close the issue?
