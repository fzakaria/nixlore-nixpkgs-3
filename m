From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perl-LWP: enable tests + a few version bumps
Date: Thu, 30 Jul 2015 19:15:45 +0000
Message-ID: <8929.c126443336@nixpkgs.nixlore.dev>
In-Reply-To: <8929@nixpkgs.nixlore.dev>
References: <8929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8929#issuecomment-126443336
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the Travis-CI job it seemed it wanted to build some 2000 packages. I did dig into that a little and it seems that it is the cacert package that is the cause of most of the builds since cacert has a dependency on LWP.  I don't know if 2000 would be considered a mass-rebuild or not, though.

In any case, thanks for the merge.
