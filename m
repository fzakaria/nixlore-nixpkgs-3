From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 15 May 2020 21:16:55 +0000
Message-ID: <87895.c629490819@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-629490819
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir Yes, I do agree with everything you said. I think I was/am getting a bit lost on this one and what the exact cause of issue is.

@evils if you're ever confused, `pkill Xwayland` is a good way to quickly check to see what exactly is running on X.
