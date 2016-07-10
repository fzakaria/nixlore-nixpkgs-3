From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 17:49:15 +0000
Message-ID: <16807.c231601518@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231601518
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or change the hash a little so that it doesn't use the cache. That def works
On Jul 10, 2016 7:48 PM, wrote:

> If you use the nix-build --check flag I think you should get the new
> source hash...
> On Jul 10, 2016 7:40 PM, "John Ericson" notifications@github.com wrote:
> 
> > @the-kenny https://github.com/the-kenny no, not at all. I mean
> > regardless of whether we bootstrap from source or not, I'd need to chase
> > down the hashes---and I personally seem to have very bad luck with the
> > prefetch scripts so usually just wait for build failures. But if you got as
> > far as the secret key stuff, then you must have all the correct hashes.
> > 
> > —
> > You are receiving this because you were mentioned.
> > Reply to this email directly, view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231601126, or mute
> > the thread
> > https://github.com/notifications/unsubscribe/AAtRrwUopHYhBBxk6_1anG6SsbbhSrg_ks5qUS6egaJpZM4JIlL3
> > .
