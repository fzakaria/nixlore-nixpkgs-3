From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] stdenv modularization
Date: Sat, 30 Aug 2014 05:52:36 +0000
Message-ID: <3847.c53949833@nixpkgs.nixlore.dev>
In-Reply-To: <3847@nixpkgs.nixlore.dev>
References: <3847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3847#issuecomment-53949833
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I should give up these efforts. It's too frustrating, and **I** already do understand the file well-enough.

I just don't like the current layout of `setup.sh`. There's a mix of function definitions (utilities, once-used helpers, phases), all interspersed with some _immediate_ variable initializations. Calling well-named functions defined in a different file seemed fine (and common practice), but that's just my personal opinion.
