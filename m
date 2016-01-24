From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] New/updated python packages related to the TREZOR hardware wallet
Date: Sun, 24 Jan 2016 19:26:14 +0000
Message-ID: <12530.c174332872@nixpkgs.nixlore.dev>
In-Reply-To: <12530@nixpkgs.nixlore.dev>
References: <12530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12530#issuecomment-174332872
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was not working there, however the working copy was dirty, I guess a bug in nox or something stopped it half-way. Is the working copy in ~/.nox really necessary? If so, what about some git reset --hard XXX at the beginning.

Nox uses the copy in `~/.nox`. If it somehow gets broken I always just `rm -rf .nox`.

> With the latest commit I could run nox-review pr 12530 with success. I guess all is good now.

That's good. Let's check again with `nox-review` after https://github.com/NixOS/nixpkgs/pull/12552 is in.

> I think the potential overlap with #7110 should be dealt with afterwards.

I don't know enough about the application you want to get in to judge that; I'm just looking at the Python packages ;-)
