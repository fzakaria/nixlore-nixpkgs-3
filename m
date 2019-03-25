From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isort: 4.3.4 -> 4.3.15
Date: Mon, 25 Mar 2019 14:29:32 +0000
Message-ID: <56884.c476221604@nixpkgs.nixlore.dev>
In-Reply-To: <56884@nixpkgs.nixlore.dev>
References: <56884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56884#issuecomment-476221604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests for the Python 2 variant are failing:

@GrahamcOfBorg build python2.pkgs.isort
