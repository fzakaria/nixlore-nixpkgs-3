From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.14.0 -> 2.14.1
Date: Fri, 11 Aug 2017 13:16:58 +0000
Message-ID: <28119.c321809419@nixpkgs.nixlore.dev>
In-Reply-To: <28119@nixpkgs.nixlore.dev>
References: <28119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28119#issuecomment-321809419
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this only broke on `release-17.03`. 
`nix-build -A git` after I cherry-picked it onto the branch.
