From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lispPackages sourced with lispPackages.clwrapper fail to load
Date: Wed, 05 Feb 2020 00:46:39 +0000
Message-ID: <79245.c582187865@nixpkgs.nixlore.dev>
In-Reply-To: <79245@nixpkgs.nixlore.dev>
References: <79245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79245#issuecomment-582187865
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - channels(root): `"nixos-19.09.2008.ea553d8c67c, nixos-hardware"`
> - channels(tlater): `"home-manager, nixpkgs-20.03pre211462.0c960262d15, nixos-19.09-19.09.1019.c5aabb0d603"`

So you are basically running unstable? Could you please test the current master (or retest in a few days when today's master reaches unstable…)?

(I have hit this on master today and pushed some changes to mitigate)
