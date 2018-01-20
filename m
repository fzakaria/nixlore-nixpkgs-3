From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.oauthenticator & dependencies
Date: Sat, 20 Jan 2018 23:57:56 +0000
Message-ID: <34079.c359211729@nixpkgs.nixlore.dev>
In-Reply-To: <34079@nixpkgs.nixlore.dev>
References: <34079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34079#issuecomment-359211729
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh - I double checked and as far as I can tell all these packages run tests. When distinct, I made the test dependencies explicit by stating `buildInputs`. It also seems some dependencies were propagated from other dependencies; I made these explicit as well.
