From: "mlvzk" <mlvzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppArmor fails to load with kernel 5.1.0
Date: Sat, 23 May 2020 19:41:02 +0000
Message-ID: <61145.c633125321@nixpkgs.nixlore.dev>
In-Reply-To: <61145@nixpkgs.nixlore.dev>
References: <61145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61145#issuecomment-633125321
X-GitHub-Login: mlvzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm, this seems to be fixed by a reboot. Is there some way to say "reboot required" from `nixos-rebuild switch`?

I just had the same issue and reboot indeed fixed it, thanks a lot
