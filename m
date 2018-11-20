From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Tue, 20 Nov 2018 16:11:47 +0000
Message-ID: <49734.c440330025@nixpkgs.nixlore.dev>
In-Reply-To: <49734@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#issuecomment-440330025
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks :)
Since we don't have a standard solution for sharing packages outside the `nixpkgs` repo, I *do* think `nixpkgs` may be a good place for this. However, if you feel like trying out [NUR](https://github.com/nix-community/NUR) and it satisfies your needs, you could go with that. Discoverability of `dockd` will be worse, so you'll need to do some promotion.
