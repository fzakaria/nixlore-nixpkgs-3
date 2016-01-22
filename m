From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noisy user profile changes, Use of uninitialized value $prevPriority
Date: Fri, 22 Jan 2016 15:22:33 +0000
Message-ID: <12541.c173948623@nixpkgs.nixlore.dev>
In-Reply-To: <12541@nixpkgs.nixlore.dev>
References: <12541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12541#issuecomment-173948623
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I didn't know about nix's buildenv.pl. It does seem to come from nix's repo based on the content.

I just made a diff between nix@1.11.1 buildenv.pl and nixpkgs@nixpkgs-unstable and it's pretty huge actually: https://gist.github.com/zimbatm/19439188a622bf04ab72
