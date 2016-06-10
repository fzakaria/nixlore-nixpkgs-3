From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SML/NJ does not compile on Mac
Date: Fri, 10 Jun 2016 15:38:27 +0000
Message-ID: <16018.c225217322@nixpkgs.nixlore.dev>
In-Reply-To: <16018@nixpkgs.nixlore.dev>
References: <16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16018#issuecomment-225217322
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley I think that will probably the path of least resistance here. I think the "pure" way to handle this would be to have a Darwin equivalent for "pkgsi686Linux" but we've never had a working i686 Darwin stdenv and it's not really very useful.

Is there a good reason for smlnj being built as a 32-bit executable?
