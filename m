From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inconsistent kernel versions: 4.12.10
Date: Fri, 15 Sep 2017 09:02:16 +0000
Message-ID: <29409.c329724677@nixpkgs.nixlore.dev>
In-Reply-To: <29409@nixpkgs.nixlore.dev>
References: <29409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29409#issuecomment-329724677
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure it's reasonable to expect modules built for `linux` to work with `linux_latest`. What about using `linuxPackages_latest.nvidia_x11`?
