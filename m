From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: 4.6-rc5 -> 4.6-rc6
Date: Mon, 02 May 2016 05:45:16 +0000
Message-ID: <15149.c216108781@nixpkgs.nixlore.dev>
In-Reply-To: <15149@nixpkgs.nixlore.dev>
References: <15149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15149#issuecomment-216108781
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I tell nixos to use this kernel?
I tried this but doesn't work: `linuxPackages = pkgs.linuxPackages_4_6;`
So I'm stuck with using `linuxPackages = pkgs.linuxPackages_4_5;` (same as here: https://github.com/kragniz/configuration.nix/blob/f427c12d1ef6ae1f1b7a60808d88f54f69834ef7/configuration.nix#L15 )

Thanks in advance.

PS: [rofl](http://bash.org/?244321) https://github.com/kragniz/configuration.nix/blob/master/configuration.nix#L168
