From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Fri, 19 Dec 2014 13:28:22 +0000
Message-ID: <5392.c67637563@nixpkgs.nixlore.dev>
In-Reply-To: <5392@nixpkgs.nixlore.dev>
References: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392#issuecomment-67637563
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really object to this, but I do think that the name `stdenv.cc` is actually worse than `stdenv.gcc`, because it incorrectly implies that it can be any C compiler, while in fact it can only be a compiler with a GCC-compatible command line interface. `stdenv.gcc` should really be read as "a compiler that behaves like GCC".
