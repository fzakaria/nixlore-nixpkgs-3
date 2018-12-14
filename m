From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown: 2.6.10 -> 3.0.1
Date: Fri, 14 Dec 2018 21:58:52 +0000
Message-ID: <52058.c447491439@nixpkgs.nixlore.dev>
In-Reply-To: <52058@nixpkgs.nixlore.dev>
References: <52058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52058#issuecomment-447491439
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I figured as much (wrt. major version -> breakage). Unfortunately, there is already a "markdown2", so we couldn't even keep v2 around as that and switch "markdown" to v3 :/

Roughly how often do these major Python upgrades occur?
