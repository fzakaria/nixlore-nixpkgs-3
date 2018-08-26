From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Throw error for removed nix-repl attribute
Date: Sun, 26 Aug 2018 00:09:08 +0000
Message-ID: <45636.c416004525@nixpkgs.nixlore.dev>
In-Reply-To: <45636@nixpkgs.nixlore.dev>
References: <45636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45636#issuecomment-416004525
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way the conditional is used makes for a weird sentence, with weird capitalization.

> Ugrade your Nix installation to a newer version and **Use** `nix repl` instead.

In my opinion, nobody would fault your for using `if then else` with two complete sentences instead of `lib.optionalString` in the message, instead of shoehorning a sentence into another one.
