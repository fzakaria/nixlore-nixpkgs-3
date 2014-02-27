From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: add opensresolv
Date: Thu, 27 Feb 2014 12:43:56 +0000
Message-ID: <1828.c36237974@nixpkgs.nixlore.dev>
In-Reply-To: <1828@nixpkgs.nixlore.dev>
References: <1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1828#issuecomment-36237974
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I hadn't thought of that! I wasn't really suggesting that we eliminate nscd entirely. I was thinking that `networking.networkmanager.enable = true` should imply disabling the hosts cache in nscd in favor of dnsmasq. But, if I can get Debian's resolvconf to work, that's obviously better.
