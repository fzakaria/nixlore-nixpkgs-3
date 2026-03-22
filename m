From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.connector-x: init at 0.4.5
Date: Sun, 22 Mar 2026 07:54:34 +0000
Message-ID: <478929.c4105752478@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929#issuecomment-4105752478
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260322075434.Q-Ua3qHFCCGR490vFMNtcq6TzxecEnQ-032OobXQNJw@z>

> I am not knowledgeable about `pkgs.__splicedPackages` but otherwise LGTM.
> 
> Also I noticed that [0.4.5](https://github.com/sfu-db/connector-x/releases/tag/v0.4.5) is released and that it supports Python 3.14:
> 
> > Add python 3.14 spport by @Vincenthays in [sfu-db/connector-x#853](https://github.com/sfu-db/connector-x/pull/853)

I have very little knowledge about splicedPackages, too. I did not find any docs about it; it's a thing that Polars uses with the same packages. It does the trick...
