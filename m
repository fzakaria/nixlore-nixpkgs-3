From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager crashes at startup with exit code 139
Date: Sat, 22 Nov 2014 03:16:47 +0000
Message-ID: <5079.c64066552@nixpkgs.nixlore.dev>
In-Reply-To: <5079@nixpkgs.nixlore.dev>
References: <5079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5079#issuecomment-64066552
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in c2740b5017dcf0f1a3be7975bdb035c77d3730bc. It was actually the `libnl` upgrade, not `pgpool`. As usual, `git bisect` is useless. Although, it was at least on the correct _screen_ of `git log` this time.
