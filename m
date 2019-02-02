From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sly: init at 0.3
Date: Sat, 02 Feb 2019 23:55:01 +0000
Message-ID: <55093.r199366833@nixpkgs.nixlore.dev>
In-Reply-To: <55093@nixpkgs.nixlore.dev>
References: <55093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55093#pullrequestreview-199366833
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> this is why I have not disabled tests

Even when using `fetchFromGitHub`, no tests are run. Hence, a `checkPhase` will have to be added once they are published on PyPI and should be disabled for now.
