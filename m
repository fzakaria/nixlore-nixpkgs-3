From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP fails on latest 17.09-small
Date: Sat, 14 Oct 2017 09:25:39 +0000
Message-ID: <30395.c336622916@nixpkgs.nixlore.dev>
In-Reply-To: <30395@nixpkgs.nixlore.dev>
References: <30395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30395#issuecomment-336622916
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue #30384 might be relevant, it also fails with a memory allocation error.

I also saw a warning in the kernel log that something has changed with the package filter kernel module but I don't have access to the machine atm to retrieve the log.

On my work machine it is

```
[   26.523125] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
```

But there networking works fine.
