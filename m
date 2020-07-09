From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Thu, 09 Jul 2020 19:04:51 +0000
Message-ID: <84973.c656299120@nixpkgs.nixlore.dev>
In-Reply-To: <84973@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#issuecomment-656299120
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pxml upstream does not look very lively, it's not building with python3.8 which will sooner or later be the default, and it has no reverse dependencies in nixpkgs... I wonder if integrating this module to nixpkgs is the best course of action.
Otherwise, the nix expression looks good and nix-review builds.
