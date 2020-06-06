From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Sat, 06 Jun 2020 16:34:07 +0000
Message-ID: <77714.c640086332@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-640086332
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [pytorch](https://hydra.nixos.org/build/121466972) and [batchgenerators](https://hydra.nixos.org/build/121466892) build fine on master with Pillow 7.1.2. 

Thanks again for being so thorough, @jonringer!

I do wonder why/if there’s a way we can improve nixpkgs[-review](https://github.com/Mic92/nixpkgs-review) in this regard, though. 

cc @Mic92
