From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging merge
Date: Fri, 17 Jul 2015 12:32:25 +0000
Message-ID: <8844.c122261322@nixpkgs.nixlore.dev>
In-Reply-To: <8844@nixpkgs.nixlore.dev>
References: <8844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-122261322
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge staging until there are binaries for (the majority of) the state of Nixpkgs _after_ the merge. If master contains mass-rebuild changes that aren't in staging yet, then I'd prefer to merge those into staging first and wait until it's been built.

Alternatively, I think it's also quite appropriate the revert the mass-rebuild changes from master and to merge staging now.
