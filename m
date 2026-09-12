From: "LQR471814" <LQR471814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when printing to canon printer
Date: Sat, 12 Sep 2026 15:29:28 +0000
Message-ID: <44330.c5646832058@nixpkgs.nixlore.dev>
In-Reply-To: <44330@nixpkgs.nixlore.dev>
References: <44330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44330#issuecomment-5646832058
X-GitHub-Login: LQR471814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get printing working on my MF3010 on [this fork](https://github.com/NixOS/nixpkgs/pull/562609) by adding an FHS environment and some of the missing paths.
