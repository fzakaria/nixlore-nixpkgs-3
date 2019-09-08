From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Sun, 08 Sep 2019 09:04:00 +0000
Message-ID: <45364.c529184277@nixpkgs.nixlore.dev>
In-Reply-To: <45364@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#issuecomment-529184277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge conflict was blocking the builds, I presume, so let me try again:

@GrahamcOfBorg build gap giac lrcalc nauty
@GrahamcOfBorg build pynac singular ecl arb
@GrahamcOfBorg build fplll iml mpfi brial
@GrahamcOfBorg build cliquer m4ri m4rie rankwidth
@GrahamcOfBorg build rubiks sympow python3Packages.cvxopt
