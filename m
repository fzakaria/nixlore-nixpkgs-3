From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "perl-modules: do not create perllocal.pod, for determinism"
Date: Sat, 19 Oct 2019 12:41:08 +0000
Message-ID: <70317.c544139608@nixpkgs.nixlore.dev>
In-Reply-To: <70317@nixpkgs.nixlore.dev>
References: <70317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70317#issuecomment-544139608
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have any insight into the perl stuff either, so not sure if
> there's a better way to fix the few failures than just adding
> `installTargets`. Just came across this when I saw a bunch of gnome3
> stuff failing due to XMLSAXExpat.

That sounds like the way to go to me.
