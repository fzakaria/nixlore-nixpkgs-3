From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Mon, 12 Aug 2019 12:41:53 +0000
Message-ID: <64922.c520408869@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-520408869
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy that there is now a patch and backporting that seems like the best option we have right now. The patch is also not that complicated but I didn't check if any previous patches are a prerequisite for it.

I also think that stateVersion should be mandatory but nothing we should discuss here now :-)
