From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 16:58:39 +0000
Message-ID: <16807.c231599036@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231599036
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because you can build gcc with any other version of gcc (within
bounds) Rust is a lot more restrictive in this regard currently
On Jul 10, 2016 6:55 PM, "John Ericson" notifications@github.com wrote:

> @dvc94ch https://github.com/dvc94ch I don't get the "keep" old versions
> around part. You can rebuild at any time though note this takes longer.
> Also note that m.n+1 must be built with m.n`.
> 
> Most distros (nixpkgs included AFIAK) don't like to rely on to many
> prebuilt binaries, and if they do, they rather avoid changing prebuilt
> binary too often.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231598926, or mute
> the thread
> https://github.com/notifications/unsubscribe/AAtRrz_6xmoReovzluGJMiSh6sHvj4PVks5qUSQbgaJpZM4JIlL3
> .
