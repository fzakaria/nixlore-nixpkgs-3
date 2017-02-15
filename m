From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 can't maximize by double clicking
Date: Wed, 15 Feb 2017 12:20:17 +0000
Message-ID: <22733.c279996773@nixpkgs.nixlore.dev>
In-Reply-To: <22733@nixpkgs.nixlore.dev>
References: <22733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22733#issuecomment-279996773
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation of Plasma probably depends on some unreliable mechanism to get its messages to the X server. This in turn causes the problem observed. In a rebooted environment I currently do not experience the issue, but that doesn't mean the issue is fixed. (Having a reliable mechanism would).

In Emacs, there should be a message displayed saying that it tried to do a maximize, but that it failed, because of some reason.
