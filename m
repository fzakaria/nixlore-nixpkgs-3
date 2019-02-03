From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sly: init at 0.3
Date: Sun, 03 Feb 2019 18:29:50 +0000
Message-ID: <55093.c460075842@nixpkgs.nixlore.dev>
In-Reply-To: <55093@nixpkgs.nixlore.dev>
References: <55093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55093#issuecomment-460075842
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda it is not using `fetchFromGitHub` it is using `fetchPyPi` thus on the next release it will be "fixed" and actual tests will run.  Are we going to remember when @r-ryantm autoupdates this package to set the `checkPhase = true`? I don't see any harm in this release running tests and passing with 0 tests run. Maybe I am misunderstanding?
