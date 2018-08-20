From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (WIP) matrix-synapse: 0.31.2 -> 0.33.0
Date: Mon, 20 Aug 2018 13:35:55 +0000
Message-ID: <43889.c414318724@nixpkgs.nixlore.dev>
In-Reply-To: <43889@nixpkgs.nixlore.dev>
References: <43889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43889#issuecomment-414318724
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: I've just learned the existence of tests for matrix-synapse, and despite this backport working in production on my server for two weeks, it appears that the NixOS test for matrix-synapse doesn't pass.

~I applied your patch on top of f45cefe91a87e0c407754e10ece27b61dc43a400 and the tests seem to pass just fine. What errors did you see?~
I did not properly apply it and tested against the old version. I also see errors with the tests.
