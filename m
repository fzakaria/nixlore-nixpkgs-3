From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Wed, 24 Jun 2020 21:00:24 +0000
Message-ID: <52939.r437002215@nixpkgs.nixlore.dev>
In-Reply-To: <52939@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#pullrequestreview-437002215
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it also makes sense to squash all of the tensorboard commits, and have just a single `python3Packages.tensorboardx: init at 2.0`.

From the perspective master branch, the meaningful change is that a package was added, the intermediate bumps are not very consequential (at least to me).
