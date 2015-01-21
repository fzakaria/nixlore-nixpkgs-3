From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: overall update
Date: Wed, 21 Jan 2015 15:38:56 +0000
Message-ID: <5727.c70859282@nixpkgs.nixlore.dev>
In-Reply-To: <5727@nixpkgs.nixlore.dev>
References: <5727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5727#issuecomment-70859282
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a package is removed from the set, it's fine to just erase the corresponding entries from `default.nix`; we don't need to keep them around for the future; the git history still has those entries for those who care.

Anyway, I'll start a new round of test builds at http://hydra.cryp.to/jobset/nixpkgs/r-packages to see what the current state of affairs is.

Thank you for your efforts.
