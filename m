From: "brookst" <brookst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Tue, 09 Apr 2024 21:11:08 +0000
Message-ID: <63489.c2046058993@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-2046058993
X-GitHub-Login: brookst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came through here looking to outright remove Baloo. I found there's a [environment.plasma6.excludePackages](https://search.nixos.org/options?channel=unstable&show=environment.plasma6.excludePackages&from=0&size=50&sort=relevance&type=packages&query=environment.plasma6.excludePackages) which can be set to a list like `[ pkgs.kdePackages.baloo ]`. There's a matching version for plasma5 also.

I'm not even sure how I came across this option but it's worked for me so thought I ought to post it in case it's what anyone else is looking for.
