From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptop: init at 0.1.0
Date: Sun, 30 Jul 2017 19:21:49 +0000
Message-ID: <27778.r53104294@nixpkgs.nixlore.dev>
In-Reply-To: <27778@nixpkgs.nixlore.dev>
References: <27778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27778#pullrequestreview-53104294
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR. Python applications do not belong in `python-packages.nix`. Please move the expression out of `python-modules` and call it from `all-packages.nix` instead. Otherwise, this looks good.
