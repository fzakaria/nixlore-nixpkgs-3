From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 19:01:28 +0000
Message-ID: <16807.c231604993@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231604993
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the hashes are a function of the build inputs so the hash of the
source package is probably only part of what makes the store location, but
don't know exactly how it's computed. Would definitely be interested if
someone has some more insight, I haven't gotten round to reading edolstras
doctor thesis yet.
On Jul 10, 2016 8:10 PM, "John Ericson" notifications@github.com wrote:

> @the-kenny https://github.com/the-kenny I g2g now, but if you do make a
> PR with what you have, I'll be glad to assist with the secret key stuff. I
> can just rename/rebase this to discuss refactors separately. For now the
> big long bootstrap chains and current way coincide, and I'll probably scale
> this back to just move the bootstrapping out of all-packages.nix but ditch
> explicit version names and source-for-ever approach anways :).
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231602550, or mute
> the thread
> https://github.com/notifications/unsubscribe/AAtRr07FMUtMN029zgdqNOl-i0g-S-Rwks5qUTV2gaJpZM4JIlL3
> .
