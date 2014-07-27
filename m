From: "nidico" <nidico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update python-meld3 from 0.6.10 to 1.0.0
Date: Sun, 27 Jul 2014 18:35:58 +0000
Message-ID: <3383.c50281652@nixpkgs.nixlore.dev>
In-Reply-To: <3383@nixpkgs.nixlore.dev>
References: <3383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3383#issuecomment-50281652
X-GitHub-Login: nidico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this returned the same result as manually grepping the nixpkgs repo for _meld3_: Only the `supervisor` package is affected and `supervisor-3.0.0` (which is the current version in both PyPI and nixos unstable) seems to be working fine with `meld-1.0.0`. So this looks good to merge.
