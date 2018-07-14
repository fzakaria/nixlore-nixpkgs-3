From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip: "printer stopped, filter failed" status
Date: Sat, 14 Jul 2018 12:06:50 +0000
Message-ID: <24662.c405019597@nixpkgs.nixlore.dev>
In-Reply-To: <24662@nixpkgs.nixlore.dev>
References: <24662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24662#issuecomment-405019597
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case it helps someone : I had a similar problem and it was solved by enabling printing with `hplipWithPlugin` as well as installing `hplip` in `environment.systemPackages`.
