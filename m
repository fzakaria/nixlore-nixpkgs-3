From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Sat, 29 Jul 2017 12:03:18 +0000
Message-ID: <27209.c318826315@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#issuecomment-318826315
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, that jobset has approx. 1% of the available shares on `hydra.nixos.org`. I don't see how that could possibly "completely stall" any other jobset. Also, please note that this jobset runs only once every couple of days -- namely when I manually trigger it --, whereas `staging` is evaluated several times per day. Therefore, I think it's appropriate for this jobset to have a slightly higher priority.
