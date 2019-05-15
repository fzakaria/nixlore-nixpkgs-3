From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openexr: fix cross-compilation
Date: Wed, 15 May 2019 14:31:57 +0000
Message-ID: <61245.c492680220@nixpkgs.nixlore.dev>
In-Reply-To: <61245@nixpkgs.nixlore.dev>
References: <61245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61245#issuecomment-492680220
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I don't know how you can draw a general story about cross compilation support from this. Maybe `openexr` is a bridge to far, but other packages aren't? Then again, `openexr` has barely changed in years. Per the upcoming RFC, I think people have a right to rip out any per-package cross patch that interferes with something important for a high tier, so what's the practical damage then?

I'm basically finished making big infra overhauls for cross; it works now. If somebody else wants a package to work a take that as external demand, not my own dream, and try to assist them. I'm obviously biased, but I think the feature is pretty popular?
