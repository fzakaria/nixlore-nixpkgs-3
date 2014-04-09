From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Wed, 09 Apr 2014 15:27:43 +0000
Message-ID: <2187.c39977621@nixpkgs.nixlore.dev>
In-Reply-To: <2187@nixpkgs.nixlore.dev>
References: <2187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2187#issuecomment-39977621
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting :-)

It might be better to set **DATE** and **TIME** to fixed but valid values (like 1970-01-01), just in case they are parsed somewhere.
