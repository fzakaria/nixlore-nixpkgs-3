From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.10.0 -> 0.11.0
Date: Wed, 20 Jul 2016 18:51:51 +0000
Message-ID: <17124.c234045367@nixpkgs.nixlore.dev>
In-Reply-To: <17124@nixpkgs.nixlore.dev>
References: <17124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17124#issuecomment-234045367
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I added another `fetchurl` but it somehow still fails.  How can I find out why it fails?  E.g. https://travis-ci.org/NixOS/nixpkgs/jobs/146186286 doesn't seem to contain an error...

I tried locally with `nix-build -v --option build-use-chroot true -A sysdig` and that works.
