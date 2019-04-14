From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.annexremote: init at 1.3.1
Date: Sun, 14 Apr 2019 11:37:13 +0000
Message-ID: <59463.r226390815@nixpkgs.nixlore.dev>
In-Reply-To: <59463@nixpkgs.nixlore.dev>
References: <59463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59463#pullrequestreview-226390815
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Ran 0 tests in 0.000s

Please add an appropriate `checkPhase`. You might have to use `fetchFromGitHub`. In that case, please ask upstream to include the tests in their PyPI tarballs in the future.
