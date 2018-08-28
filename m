From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include Tensorflow C++ Artifacts
Date: Tue, 28 Aug 2018 00:33:18 +0000
Message-ID: <31046.c416412032@nixpkgs.nixlore.dev>
In-Reply-To: <31046@nixpkgs.nixlore.dev>
References: <31046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31046#issuecomment-416412032
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp Thanks for pointing that out; I hadn't noticed it.

The existing libtensorflow derivation isn't great, though. It just grabs upstream's binary, and TF has loads of build-time options. I suppose that's separate from this issue.
