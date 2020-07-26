From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: 10.0.0 -> 10.0.1
Date: Sun, 26 Jul 2020 10:03:13 +0000
Message-ID: <88248.c663968301@nixpkgs.nixlore.dev>
In-Reply-To: <88248@nixpkgs.nixlore.dev>
References: <88248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88248#issuecomment-663968301
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, somehow forgot to mention it here.
The problem is with recommonmark and sphinx3 not working nicely together (see #93117).

To test building you can revert `./pkgs/development/python-modules/sphinx` to commit 84cf00f98031e93f389f1eb93c4a7374a33cc0a9.
