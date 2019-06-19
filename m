From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlog: 1.2.12 -> 1.2.14
Date: Wed, 19 Jun 2019 06:33:55 +0000
Message-ID: <63475.c503426773@nixpkgs.nixlore.dev>
In-Reply-To: <63475@nixpkgs.nixlore.dev>
References: <63475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63475#issuecomment-503426773
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw: I **don't** think this should be backported. This is a patchlevel-release, but there are new features in the library adn this is the second release after six(!!!) years... (the other one was just 15 days ago) ... 

So I would rather say "Hey, patchlevel... but there be dragons!". So I would say: **don't backport this bump!**
