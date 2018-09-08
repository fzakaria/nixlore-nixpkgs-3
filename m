From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nix minimal version: 1.11 -> 2.0
Date: Sat, 08 Sep 2018 18:29:38 +0000
Message-ID: <45779.c419663632@nixpkgs.nixlore.dev>
In-Reply-To: <45779@nixpkgs.nixlore.dev>
References: <45779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45779#issuecomment-419663632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.0 has been the default during whole stable 18.03, and it's basically backward compatible with 1.x.  I expect we will document some hints for such upgrade leaps, but it only happens for combinations of versions whose support didn't overlap (several months separating the periods).

EDIT: the most "unusual" fact seems that our OS support cycle only takes half a year.
