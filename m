From: "sbruce" <sbruce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated atom to 1.0.10
Date: Thu, 10 Sep 2015 11:22:11 +0000
Message-ID: <9605.c139208206@nixpkgs.nixlore.dev>
In-Reply-To: <9605@nixpkgs.nixlore.dev>
References: <9605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9605#issuecomment-139208206
X-GitHub-Login: sbruce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar https://github.com/domenkozar Atom starts up without an
error. The console log, in Atom, is also empty.

On Thu, Sep 10, 2015 at 2:03 AM, Domen Kožar notifications@github.com
wrote:

> @sbruce https://github.com/sbruce can you try running it like nix-shell
> -p atom --pure --command "atom" -I <path to where nixpkgs folder with
> atom_1_0_11 is in>
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9605#issuecomment-139157350.
