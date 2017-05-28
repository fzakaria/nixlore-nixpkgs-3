From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Sun, 28 May 2017 10:14:32 +0000
Message-ID: <26144.c304504792@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#issuecomment-304504792
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use `nix-build '<nixpkgs>' -A gnuradio` -p only makes sense for nix-shell, same for --pure but I think that's just ignored. You can also force a rebuild by adding `--check` without having to run a garbage collect first.
