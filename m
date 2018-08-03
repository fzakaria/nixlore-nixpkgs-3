From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs tarball: using ag alias breaks eval-release.nix check
Date: Fri, 03 Aug 2018 20:12:09 +0000
Message-ID: <44299.c410363727@nixpkgs.nixlore.dev>
In-Reply-To: <44299@nixpkgs.nixlore.dev>
References: <44299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44299#issuecomment-410363727
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like there is not a consensus on doing this. If so I am perfectly fine with someone reverting 0d8076b99cce5c6638abeb28153c42f698e1bc18. I just hate to see us backsliding into using aliases once work has been done removing them.
