From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scyther: init at 1.1.3
Date: Fri, 23 Jun 2017 09:48:09 +0000
Message-ID: <26785.c310623194@nixpkgs.nixlore.dev>
In-Reply-To: <26785@nixpkgs.nixlore.dev>
References: <26785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26785#issuecomment-310623194
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Ah, so you tried this before? I thought about fixing up some things, including having mutliple versions (including latest master and the compromise-0.9.2 version), being able to build it on Darwin and excluding the gui part.

The reason I put this in a single package is because when people want to install the `scyther` package, they're gonna want the GUI version, only rarely someone would want only the CLI part. With the option to turn the GUI off this works nicely.

Referring https://github.com/Infinisil/nix-scyther/blob/master/default.nix
