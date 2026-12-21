From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishMinimal: rename to fish.minimal
Date: Mon, 21 Dec 2026 11:21:22 +0000
Message-ID: <510353.c7910376977@nixpkgs.nixlore.dev>
In-Reply-To: <510353@nixpkgs.nixlore.dev>
References: <510353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510353#issuecomment-7910376977
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the goal is to stop the bot from bumping fishMinimal, then I think we can try https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates#Disabling_nixpkgs-update_for_individual_packages
> 
> Otherwise this breaks caching of the fish minimal package unless you add an alias back, which defeats the purpose of removing it.

I think we should do this. I am going through some stuff IRL atm though, so I probably won't be able to do this immediately. Feel free to put up another pr or force push to this one.
