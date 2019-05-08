From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: init at 9.1.0 (released today)
Date: Wed, 08 May 2019 08:34:07 +0000
Message-ID: <60860.c490399485@nixpkgs.nixlore.dev>
In-Reply-To: <60860@nixpkgs.nixlore.dev>
References: <60860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60860#issuecomment-490399485
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, your two commits (or equivalent) were pushed post-merge.  Support of gcc9 for less usual **languages**:
 - fortran is waiting for feedback: https://github.com/NixOS/nixpkgs/issues/61130
 - go would suffer from cycle between .out and .lib (same as some older versions IIRC), and there seems not enough demand
 - D is now supported upstream, but I've done nothing around that
 - Ada was abandoned by us long ago &ndash; due to difficult bootstrapping and practically no demand
