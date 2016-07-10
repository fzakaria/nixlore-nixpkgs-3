From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 17:10:55 +0000
Message-ID: <16807.c231599623@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231599623
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The even bigger issue is if someone makes a change to the rustc package,
all previous versions need to be rebuilt
On Jul 10, 2016 7:08 PM, "David Craven" david@craven.ch wrote:

> That's my opinion too
> On Jul 10, 2016 7:07 PM, "Moritz Ulrich" notifications@github.com wrote:
> 
> > I don't think we should keep a chain around. On a new release we should
> > just integrate the previous stable as a -binary for bootstrap.
> > 
> > —
> > You are receiving this because you were mentioned.
> > Reply to this email directly, view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231599487, or mute
> > the thread
> > https://github.com/notifications/unsubscribe/AAtRr8eXDSsbUUPAr-PNfoeYjDNOjIuYks5qUSbtgaJpZM4JIlL3
> > .
