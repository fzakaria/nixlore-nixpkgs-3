From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Wed, 27 Mar 2019 19:47:49 +0000
Message-ID: <57519.c477321019@nixpkgs.nixlore.dev>
In-Reply-To: <57519@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#issuecomment-477321019
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added the `needs: changelog` label, because it should make people more aware of this when writing NixOS modules and we ideally have more services using this option.

Just also checking back with @samueldr and @lheckemann whether we possibly want this in NixOS 19.03.
