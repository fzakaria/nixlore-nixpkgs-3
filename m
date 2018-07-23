From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 23 Jul 2018 14:44:15 +0000
Message-ID: <41340.c407082936@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-407082936
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout it's the last two at this very moment on that list.

PR is open now: https://github.com/NixOS/nixpkgs/pull/44009

Hydra testing is done on linux, but it has quite a few packages left for arch/darwin, so probably merge is imminent for tomorrow.
