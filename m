From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Sat, 02 Feb 2019 23:01:00 +0000
Message-ID: <53672.c460006919@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-460006919
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected this using [this VM test](https://gist.github.com/aszlig/10d4a8541826d7cc922bcc86476f5376) and the commit that causes the regression is https://github.com/torvalds/linux/commit/8099b047ecc431518b9bb6bdbba3549bbecdc343.
