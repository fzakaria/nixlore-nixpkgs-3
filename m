From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document pinning nixpkgs in manual
Date: Thu, 10 Aug 2017 06:10:47 +0000
Message-ID: <27994.c321460333@nixpkgs.nixlore.dev>
In-Reply-To: <27994@nixpkgs.nixlore.dev>
References: <27994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27994#issuecomment-321460333
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried @puffnfresh 's implementation today, seems to work. Only issue was an ergonomic one, I wasn't sure how to get the sha256 so I used `nix-prefetch-git` as suggested [here](https://github.com/Gabriel439/haskell-nix/tree/master/project0#pinning-nixpkgs) to fetch the revision and get the hash, and then copy/pasted the output. A bit tedious, not sure if there's a better way.
