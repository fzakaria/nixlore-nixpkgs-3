From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mnist: init at 0.2.2
Date: Thu, 28 Feb 2019 13:18:03 +0000
Message-ID: <56518.r209063107@nixpkgs.nixlore.dev>
In-Reply-To: <56518@nixpkgs.nixlore.dev>
References: <56518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56518#pullrequestreview-209063107
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add yourself to `maintainer-list.nix` in a separate commit and change the commit message of the existing one to the PR's title.

> Ran 0 tests in 0.000s

Please provide an appropriate `checkPhase` or, if there are no tests, set `doCheck = false` and add a comment with the reason.

Finally, please make the python2 build work.
