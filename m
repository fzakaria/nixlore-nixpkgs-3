From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Tue, 11 Feb 2014 07:47:24 +0000
Message-ID: <1375.c34732545@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-34732545
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Humm one idea would be to have cryptocurrencies folder and put there all
crypto currencies releated stuff. So we would have bitcoin.nix where only
bitcoin builder would be in default.nix you would have all currencies. Then
when you woud want to package ethereum, you would only add ethereum.nix
file and put it into default.nix that would be it.

On Tue, Feb 11, 2014 at 5:58 AM, James Cook notifications@github.comwrote:

> Good point; it does seem to work well in existing cases. Now I am not so
> attached to separate files.
> 
> I put all the coins in one file and removed all the individual coins
> except bitcoin from all-packages.nix. I also renamed the directory to
> bitcoin_etc. Maybe a better name is possible.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1375#issuecomment-34726587
> .
