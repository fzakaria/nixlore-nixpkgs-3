From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql: Error first init mysql databases
Date: Sun, 15 Mar 2020 11:15:22 +0000
Message-ID: <82428.c599196588@nixpkgs.nixlore.dev>
In-Reply-To: <82428@nixpkgs.nixlore.dev>
References: <82428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82428#issuecomment-599196588
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `mariadb.client` then there no reason to split package because you install both anyways. Arch Linux probably doesn't offer `initialScript` option so it makes sense.
