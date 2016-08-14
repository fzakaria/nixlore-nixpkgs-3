From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clisp-2.49 doesn't work with PaX on nixos-unstable
Date: Sun, 14 Aug 2016 17:42:47 +0000
Message-ID: <17713.c239686372@nixpkgs.nixlore.dev>
In-Reply-To: <17713@nixpkgs.nixlore.dev>
References: <17713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17713#issuecomment-239686372
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every interpreter in the tree without `paxmark` is likely broken under grsec currently. If you are motivated to do so, simply adding `paxmark m` on the appropriate binary should fix the problem.
