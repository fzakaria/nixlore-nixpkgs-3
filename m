From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte-ng: don't run configure as part of autogen, since it runs w/o args
Date: Wed, 20 Dec 2017 21:03:06 +0000
Message-ID: <32910.c353181669@nixpkgs.nixlore.dev>
In-Reply-To: <32910@nixpkgs.nixlore.dev>
References: <32910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32910#issuecomment-353181669
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW bit of historical context from git history: https://github.com/NixOS/nixpkgs/commit/45bf78373edb67b229ab9c087555b7a2d5a9d0a9

Hmm, `autogen.sh` runs `gtkdocize --copy --flavour no-tmpl`.

I don't see a good way to do this ourselves, I vote using approach currently in the PR.
