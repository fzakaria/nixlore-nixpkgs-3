From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Sat, 10 Feb 2018 18:26:02 +0000
Message-ID: <34167.c364678386@nixpkgs.nixlore.dev>
In-Reply-To: <34167@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#issuecomment-364678386
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment should be added in order not to confuse other contributors. When I see "Ran 0 tests in 0.000s", I sometimes try to look up what the correct `checkPhase` would be, in this case just to find that there are no tests. If you disable tests and add a comment, everyone will know that it's fine like that.
