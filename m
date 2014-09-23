From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Review PR in travis with nox-review
Date: Tue, 23 Sep 2014 09:59:53 +0000
Message-ID: <4195.c56497702@nixpkgs.nixlore.dev>
In-Reply-To: <4195@nixpkgs.nixlore.dev>
References: <4195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4195#issuecomment-56497702
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu the "fatal: attempt to fetch/clone from a shallow repository" is misleading, nothing is actually wrong. The interesting part is "Nothing changed", which mean there seem to be nothing new to build.

I'll tweak nox-review to remove that misleading error message.
