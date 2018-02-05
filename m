From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapper: Doesn't take snapshots
Date: Mon, 05 Feb 2018 04:12:08 +0000
Message-ID: <34595.c362977068@nixpkgs.nixlore.dev>
In-Reply-To: <34595@nixpkgs.nixlore.dev>
References: <34595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34595#issuecomment-362977068
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.snapper.configs."root".subvolume = "/";`
