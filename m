From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] version updates: monit, movit, volatility, vigra
Date: Sat, 05 Aug 2017 15:33:17 +0000
Message-ID: <27947.c320450160@nixpkgs.nixlore.dev>
In-Reply-To: <27947@nixpkgs.nixlore.dev>
References: <27947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27947#issuecomment-320450160
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus please correct me if I'm wrong: It looks to me like qt56.qtbase is the reason for the failing build[s]. For me (also for the [hydra](https://hydra.nixos.org/eval/1381252?filter=qtbase&compare=1381197&full=#tabs-still-fail)) tt's already failing to build on the current master.
