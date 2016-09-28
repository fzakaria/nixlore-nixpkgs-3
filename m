From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add xdxf2slob tool and dependencies
Date: Wed, 28 Sep 2016 14:02:21 +0000
Message-ID: <18963.c250175354@nixpkgs.nixlore.dev>
In-Reply-To: <18963@nixpkgs.nixlore.dev>
References: <18963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18963#issuecomment-250175354
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the tests in the `slob` package didn't seem to run. I've force-pushed a new commit which runs the test suite explicitly in `checkPhase`.
