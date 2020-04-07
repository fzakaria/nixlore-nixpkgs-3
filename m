From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 2020-03-24 -> 2020-04-07
Date: Tue, 07 Apr 2020 11:40:03 +0000
Message-ID: <84501.c610337188@nixpkgs.nixlore.dev>
In-Reply-To: <84501@nixpkgs.nixlore.dev>
References: <84501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84501#issuecomment-610337188
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the `flake` changes have been merged into master (which also fixed the build any made my PR obsolete). Will update the PR accordingly today.

> Could this be the reason why I've been getting segmentation faults after completing the hydra migration?

Uhm what? I'm not sure tbh since those issues appeared after the latest `nixUnstable` bump. Which package are you using now? And when did that happen?
