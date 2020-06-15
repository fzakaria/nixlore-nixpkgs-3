From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 1.10.45 -> 5.3.5
Date: Mon, 15 Jun 2020 17:17:10 +0000
Message-ID: <79472.c644262441@nixpkgs.nixlore.dev>
In-Reply-To: <79472@nixpkgs.nixlore.dev>
References: <79472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79472#issuecomment-644262441
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 5.3.5, still crashed immediately with:

```
> ./result/bin/superproductivity
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
Saving backups to /home/zoid/.config/superProductivity/backups
{ enabled: null, showDevTools: false, mode: 'bottom' }
fish: “./result/bin/superproductivity” terminated by signal SIGTRAP (Trace or breakpoint trap)
```

Are you still interested in this package, @offlinehacker ?
