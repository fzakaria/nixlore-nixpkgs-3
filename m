From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 14:12:10 +0000
Message-ID: <34023.c358976454@nixpkgs.nixlore.dev>
In-Reply-To: <34023@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#issuecomment-358976454
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am curious to play with 8.4.x, too! I'd say let's add overrides incrementally and make sure each of them is (a) necessary, (b) known to upstream, and (c) somewhat documented. :-) I'll enable a bunch of Hydra builds for 8.4.x at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates so that we can get a feel for the general state of the package set. That jobset builds the `haskell-updates` branch of https://github.com/peti/nixpkgs where I usually push all changes for testing before they go to `master`.
