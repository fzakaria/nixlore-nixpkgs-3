From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Tue, 03 Apr 2018 08:25:10 +0000
Message-ID: <37784.c378169663@nixpkgs.nixlore.dev>
In-Reply-To: <37784@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#issuecomment-378169663
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Please make sure every package has an appropriate `checkPhase` if it provides tests. Otherwise, please set `doCheck = false` and add an inline comment with the reason.
