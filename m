From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: Add rc-manager option
Date: Mon, 17 Jun 2019 15:07:22 +0000
Message-ID: <61949.r250556874@nixpkgs.nixlore.dev>
In-Reply-To: <61949@nixpkgs.nixlore.dev>
References: <61949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61949#pullrequestreview-250556874
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reproduced the issue by adding something to my system and doing a `nixos-rebuild test` and watched the `/etc/resolv.conf` loose it's nameservers. So to regain my nameservers I reconnected to my wifi.

Then I applied this patch and did another `nixos-rebuild test` and still had the nameservers in there.

Reviewed-by: etu <etu@users.noreply.github.com>
