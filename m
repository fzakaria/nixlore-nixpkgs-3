From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-info: multi-user? "no" when run as root
Date: Mon, 25 Mar 2019 16:28:08 +0000
Message-ID: <58254.c476275233@nixpkgs.nixlore.dev>
In-Reply-To: <58254@nixpkgs.nixlore.dev>
References: <58254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58254#issuecomment-476275233
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, for some values of «yes» — requesting a Nix build as root does not go through the daemon.

Maybe it should be a separate answer. Multi-user? `yes`/`no`/`root`
