From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ssdp: fix build
Date: Sat, 26 Dec 2026 22:51:02 +0000
Message-ID: <607691.c8105429828@nixpkgs.nixlore.dev>
In-Reply-To: <607691@nixpkgs.nixlore.dev>
References: <607691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607691#issuecomment-8105429828
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try pythonRelaxBuildSystem

That doesn't seem to help. If I understand correctly it's because this package depends on both `flit-core` and `flit-scm` and the latter pins version 3 since https://github.com/NixOS/nixpkgs/commit/1aa62a7971980d6ca0e6ff1f5dd3fd76b7a46834
