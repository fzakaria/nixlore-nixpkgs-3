From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set default kernel to 3.8
Date: Fri, 10 May 2013 06:12:02 +0000
Message-ID: <501.c17705866@nixpkgs.nixlore.dev>
In-Reply-To: <501@nixpkgs.nixlore.dev>
References: <501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501#issuecomment-17705866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've got `linuxPackages_latest` alias (ATM 3.9), so whatever policy we choose for the default `linuxPackages`, we can create more aliases+policies, like `linuxPackages_latest_longterm` (ATM 3.4) or even `linuxPackages_latest_debian` (ATM 3.2, IMO), etc. All of similar will be built anyway, it's just question of choosing the policy and name :-)

I don't see any reason why this should be connected to stdenv-upgrades in any way.
