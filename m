From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Sat, 19 May 2018 09:07:44 +0000
Message-ID: <40556.c390391435@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-390391435
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required build and test dependencies are listed in nim's Travis CI configuration file [here](https://github.com/nim-lang/Nim/blob/v0.18.0/.travis.yml).

It seems that some `nimble` packages need to be installed (at least temporarily in the test environment) to properly run the tests.
