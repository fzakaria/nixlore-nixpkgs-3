From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Mon, 13 Aug 2018 07:44:05 +0000
Message-ID: <44841.c412434665@nixpkgs.nixlore.dev>
In-Reply-To: <44841@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#issuecomment-412434665
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the test: it seems as the build of the Hydra derivation fails when evaluating the test expression (not sure why though), but it works fine, when running `nix-build -A hydra` and after that the test (since the expression is in the Nix store then).
The test itself breaks (not sure why ATM, but the test jobset breaks). I started investigating with a VM and the interactive test driver and will continue with this tonight.
