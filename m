From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing tests for Google Compute Engine
Date: Thu, 21 Dec 2017 18:44:53 +0000
Message-ID: <32944.c353426616@nixpkgs.nixlore.dev>
In-Reply-To: <32944@nixpkgs.nixlore.dev>
References: <32944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32944#issuecomment-353426616
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. It was broken by #32244, not by an update of `google-compute-engine`.
2. This PR does not fix tests since after this change the check phase prints "Ran 0 tests in 0.000s", it just ensures that the tests do not run without errors. I have reverted it and explicitly disabled the check phase in 3701531dbde5acec575eafd3cc5297985facb24b.
3. Please, read [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and follow its rules on naming commit messages.
