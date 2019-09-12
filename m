From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Thu, 12 Sep 2019 13:40:20 +0000
Message-ID: <68546.c530831278@nixpkgs.nixlore.dev>
In-Reply-To: <68546@nixpkgs.nixlore.dev>
References: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546#issuecomment-530831278
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Viewing https://dist.torproject.org/torbrowser/, versions 8.5.5, 8.5.6 and 9.0a6 are the only one accessible from that mirror. I'm not sure why the earlier released versions no longer are published.

I expect that the Tor project does not distribute old versions of their software due to its security-critical nature. Also, because it is networking software, there are probably compatibility concerns.

As for the GitHub repo, it's a mess and has not updated properly in a year, so it doesn't have releases later than 8.0.2.
