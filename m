From: "np" <np@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] New/updated python packages related to the TREZOR hardware wallet
Date: Sun, 24 Jan 2016 19:06:29 +0000
Message-ID: <12530.c174331295@nixpkgs.nixlore.dev>
In-Reply-To: <12530@nixpkgs.nixlore.dev>
References: <12530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12530#issuecomment-174331295
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not working there, however the working copy was dirty, I guess a bug in `nox` or something stopped it half-way. Is the working copy in `~/.nox` really necessary? If so, what about some `git reset --hard XXX` at the beginning.

With the latest commit I could run `nox-review pr 12530` with success. I guess all is good now.

I think the potential overlap with #7110 should be dealt with afterwards.
