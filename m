From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Rust and cargo improvements
Date: Wed, 15 Jun 2016 11:19:35 +0000
Message-ID: <16052.c226158927@nixpkgs.nixlore.dev>
In-Reply-To: <16052@nixpkgs.nixlore.dev>
References: <16052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16052#issuecomment-226158927
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe. If I would make a wild guess I'd say this happens when a submodule
gets a new branch. But I haven't looked into this, since once it's
committed the package is in the binary cache, so it isn't an issue until
you make a change...
On Jun 15, 2016 1:13 PM, "Moritz Ulrich" notifications@github.com wrote:

> Ugh, non-determinism in fetchgit isn't good. It pulls quite a bunch of
> submodules (I think), maybe it's related to that?
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/16052#issuecomment-226157733, or mute
> the thread
> https://github.com/notifications/unsubscribe/AAtRr6861CK49DlWtNivyJUDE2nav8z7ks5qL95SgaJpZM4IwQmw
> .
