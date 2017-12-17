From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Sun, 17 Dec 2017 19:47:18 +0000
Message-ID: <32737.c352280348@nixpkgs.nixlore.dev>
In-Reply-To: <32737@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#issuecomment-352280348
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR looks ready to merge, but "coqPackages: wip" suggests that the last commit is work in progress, i.e. unfinished. Do you consider it ready?

> Do you know if there is a way to inherit *all* attributes from a set?

There is `{ one = set; } // another-set`, but it is not used in `all-packages` and there is no equivalent with `inherit`. IMHO explicit inherit of coq attributes is fine.
