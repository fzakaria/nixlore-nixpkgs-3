From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix idris gcc builds on darwin and disable broken package
Date: Thu, 20 Sep 2018 18:22:26 +0000
Message-ID: <46410.c423284477@nixpkgs.nixlore.dev>
In-Reply-To: <46410@nixpkgs.nixlore.dev>
References: <46410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46410#issuecomment-423284477
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly setting gcc should be preferred over `gccStdenv`, brings more problems than it's worth, apparently.
