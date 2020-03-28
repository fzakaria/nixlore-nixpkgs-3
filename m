From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Torch is busted
Date: Sat, 28 Mar 2020 02:28:14 +0000
Message-ID: <71888.c605382471@nixpkgs.nixlore.dev>
In-Reply-To: <71888@nixpkgs.nixlore.dev>
References: <71888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71888#issuecomment-605382471
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only is it broken, it's completely unmaintained and dead upstream:

https://github.com/torch/torch7#development-status

> As of 2019, the Torch-7 community is close to non-existent.

It appears that the useful bits have been ported over to `pytorch`, and the rest left to rot.  Let's remove the remains.
