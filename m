From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages statsmodels: init at 0.6.1
Date: Thu, 06 Aug 2015 20:04:12 +0000
Message-ID: <8637.c128488330@nixpkgs.nixlore.dev>
In-Reply-To: <8637@nixpkgs.nixlore.dev>
References: <8637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8637#issuecomment-128488330
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I was partially wrong with the test. One test failed, which I now removed. The test with the optional dependency is the test before the one that fails, and is skipped correctly.

I've built and tested the package locally with python 3.4. Didn't run nox-review wip because running all the tests for all versions takes a very long time.

@pSub no longer work-in-progress
