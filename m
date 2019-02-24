From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate support editions
Date: Sun, 24 Feb 2019 18:02:45 +0000
Message-ID: <55972.c466800240@nixpkgs.nixlore.dev>
In-Reply-To: <55972@nixpkgs.nixlore.dev>
References: <55972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55972#issuecomment-466800240
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier It hasn't been easy to get a hold of you on IRC, the Nest, Github or elsewhere - and not for a lack of trying. What is your preferred method of communication?

The second sentence of the README points people at the current repository on Pijul and has done so for a while. The README also makes it abundantly clear that the fork is **not** the development repository of carnix, and is merely attempting to track the source for the various versions of carnix on crates.io.

As I've [just pushed](https://github.com/nix-community/carnix/commits/master) the sources of Carnix 0.8.6 - 0.9.6 (extracted from crates.io, as it is not easily possible to get those from the [patch list](https://nest.pijul.com/pmeunier/carnix:master/patches)) I can take care of updating the README and making this even clearer.

Occasionally people will go looking for the source of `carnix` and either fail to find it entirely, or not be able to find the version they're looking for. The fork at `nix-community` is supposed to help with that.

> these few lines of text are still your main contribution to this project so far

I'm not claiming to be a contributor to `carnix` itself anywhere, the repository is a mirror. But just to make it clear: My "contribution" is painstakingly extracting sources from crates.io, mirroring them into `git` with appropriate commits and tags and attempting to figure out what changed between versions to provide a changelog of sorts. These things are necessary due to your source repository frequently not matching what is released on crates.io or not being available at all.

I am grateful for your work on `carnix`, but that is separate from the structure that has to exist around such a project as it gains more traction.

> and you can get a 404 from GitHub and from the Pijul Nest if the authors move their repositories

This isn't really relevant to this discussion, but Github establishes redirects if repositories are moved. (See for example the redirect on [google/pulldown-cmark](http://github.com/google/pulldown-cmark)). This may be a useful feature to add to the Nest.
