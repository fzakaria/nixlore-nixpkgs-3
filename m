From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Tue, 09 Aug 2016 20:48:22 +0000
Message-ID: <12895.c238686280@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-238686280
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've switched to this branch on my own machine (along with the grsecurity kernel) a couple of days ago. Everything has continued to work nicely.

(That said, is there anything I need to do besides checkout this branch and do a `nixos-rebuild switch`? A large number of packages were rebuilt, which looks promising, but I don't know how to verify the hardened-ness of the outputs.)
