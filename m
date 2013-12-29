From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sun, 29 Dec 2013 17:23:43 +0000
Message-ID: <1407.c31320962@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31320962
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bleh kippo would require quite some rewrite to make it a python package, i was trying to monkey patch it now, but it was ugly and i don't currently have will to contribute to old google code repos(besides being quite sick of python) I also think that until it does not represents a normal python package, which would have any meaning in nix packages, it is just fine to put in nixos module.

I would just use environment.etc to put config to etc, so all these substitues would not be needed anymore, making it more compact. Everything else seems ok to me, so good job :)
