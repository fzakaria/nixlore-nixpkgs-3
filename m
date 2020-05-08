From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Fri, 08 May 2020 03:01:38 +0000
Message-ID: <84973.r407966137@nixpkgs.nixlore.dev>
In-Reply-To: <84973@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#pullrequestreview-407966137
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It'd be much nicer if these all built on python 3.7 and 3.8, but at least Nix will skip them and their dependencies, so it won't cause build failures in Hydra.  Ideally upstream gets their act together!  

In the meantime, the actual packaging expressions look good to me.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
