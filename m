From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab doesn't work on non-NixOS host systems
Date: Thu, 10 Dec 2015 08:01:35 +0000
Message-ID: <11592.c163528196@nixpkgs.nixlore.dev>
In-Reply-To: <11592@nixpkgs.nixlore.dev>
References: <11592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11592#issuecomment-163528196
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend as first step to enable  `use-chroot` in  `/etc/nix.conf`. see `man nix.conf`
