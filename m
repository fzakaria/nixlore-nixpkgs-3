From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hotfixes for nixos-unstable
Date: Wed, 24 Jun 2015 10:00:39 +0000
Message-ID: <8480.c114811646@nixpkgs.nixlore.dev>
In-Reply-To: <8480@nixpkgs.nixlore.dev>
References: <8480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8480#issuecomment-114811646
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's called unstable for a reason. The alternative is to use one of the stable channels, which are much less likely to have such regressions.

And where would we cherry-pick commits to? The unstable channel is built from the master branch, which presumably already has the fixes you want to cherry-pick... Of course, you _can_ create a local branch, based on the current channel Git version, and cherry-pick any desired commits (as described here: http://hydra.nixos.org/job/nixos/trunk-combined/nixos.manual.x86_64-linux/latest/download-by-type/doc/manual/sec-getting-sources.html).
