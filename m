From: "sjourdois" <sjourdois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: lxml: 3.3.6 -> 3.4.4
Date: Tue, 10 Nov 2015 21:12:52 +0000
Message-ID: <10913.c155567610@nixpkgs.nixlore.dev>
In-Reply-To: <10913@nixpkgs.nixlore.dev>
References: <10913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10913#issuecomment-155567610
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build '<nixpkgs>' -A python3Packages.testrepository builds on darwin, no idea why it does not on pypy (which I can't try because pypy does not build on darwin)
