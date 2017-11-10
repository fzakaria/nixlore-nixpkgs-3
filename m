From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-chrootenv: add iana-etc, fixes #25443
Date: Fri, 10 Nov 2017 13:33:40 +0000
Message-ID: <31480.r75756862@nixpkgs.nixlore.dev>
In-Reply-To: <31480@nixpkgs.nixlore.dev>
References: <31480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31480#pullrequestreview-75756862
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've just rebuilt `steam-run` with this change and I can verify that after this change `/etc/services` is properly populated, and that it wasn't before. I don't have Borderlands 2, but I plan to buy it soon, I'll test it then. Again, thanks <3

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
