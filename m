From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update python-cryptography to 1.0.
Date: Sun, 16 Aug 2015 11:37:23 +0000
Message-ID: <9274.c131530063@nixpkgs.nixlore.dev>
In-Reply-To: <9274@nixpkgs.nixlore.dev>
References: <9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9274#issuecomment-131530063
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does build for me, for python34, which I guess is the default.  I'm assuming from the fact that you had to add enum34, that that's not the one you're building against?

Trying to work through the issues that arise from 'nox-review' has actually led me to tweak this change a bit (as well as fix what seems to be a bunch of unbuildable packages) in some of the ways you note; I hope to finish working through those issues today, at which time I'll update this PR.
