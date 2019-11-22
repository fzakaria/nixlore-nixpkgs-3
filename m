From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Fri, 22 Nov 2019 12:53:09 +0000
Message-ID: <73223.c557520624@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-557520624
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do the problems manifest? From my previous socket activation experience, everything seems to be allright? :/

After circling back to this I have found the problem! Another case of [PEBKAC](https://www.computerhope.com/jargon/p/pebkac.htm) seems to be the culprit, as I can't reproduce any problems now and everything is running smoothly...

Next steps:
- [x] test without using sockets
- [ ] have other people test
