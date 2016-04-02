From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 02 Apr 2016 15:32:35 +0000
Message-ID: <7701.c204737914@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-204737914
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have recently built tools from #14379 so I've just cherry-picked https://github.com/NixOS/nixpkgs/pull/14379/commits/531b3e30288647e41c2ff945aa85922a09107635. Trying to build `hello` now; I'll report back (it's still on `gcc` and would be there for some time).

EDIT: The tools are just ordinary `make-bootstrap-tools.nix` result built on some recent master several days ago.
