From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inconsistent kernel versions: 4.12.10
Date: Fri, 15 Sep 2017 11:59:22 +0000
Message-ID: <29409.c329761644@nixpkgs.nixlore.dev>
In-Reply-To: <29409@nixpkgs.nixlore.dev>
References: <29409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29409#issuecomment-329761644
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also try to refer to it as `config.boot.kernelPackages.nvidia_x11`, that ensures they'll remain in sync if you later decide to change `boot.kernelPackages`.
