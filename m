From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Sat, 19 Nov 2016 22:01:18 +0000
Message-ID: <20490.c261742583@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261742583
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @joachifm! This works for me now.

@spacekitteh, can you not do what I'm doing? It seems to work...

```
# zgrep CONFIG_GRKERNSEC= /proc/config.gz
CONFIG_GRKERNSEC=y
```
