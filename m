From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: explicitly set link up on host for extraVeths
Date: Mon, 14 Jan 2019 08:12:25 +0000
Message-ID: <53871.c453926110@nixpkgs.nixlore.dev>
In-Reply-To: <53871@nixpkgs.nixlore.dev>
References: <53871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53871#issuecomment-453926110
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great stuff. We should at sometime make 'nixos-container behave more like systemd-nspawn upstream and use the upstream systemd-networkd config so that these kind of bugs happen less.
