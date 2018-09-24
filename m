From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Deprecate `overrideScope` in lieu of `overrideScope'` taking arguments in the conventional order
Date: Mon, 24 Sep 2018 09:21:09 +0000
Message-ID: <47238.c423917593@nixpkgs.nixlore.dev>
In-Reply-To: <47238@nixpkgs.nixlore.dev>
References: <47238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47238#issuecomment-423917593
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think breaking people's Nix expressions just for "consistency" is a good idea, especially since the resulting error messages will likely be baffling. It also makes it impossible to share a Nix expression using `overrideScope` between (say) 18.03 and 18.09 machines.
