From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Fri, 01 Jun 2018 08:37:22 +0000
Message-ID: <41328.c393810795@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-393810795
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Please specify an appropriate `checkPhase`, probably `${python.interpreter} -m unittest discover`. You might have to use `fetchFromGitHub`.

Also, do you want to maintain this package?
