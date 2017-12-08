From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Fri, 08 Dec 2017 04:00:06 +0000
Message-ID: <32434.c350166109@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-350166109
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an interesting question: since icc & friends are not free software, how would this be handled in nixpkgs? Normally a non-free derivation can be tagged (with meta I think?) that the derivation is non-free.  Would that get enforced correctly for users who try to use a parallel studio stdenv but have allowUnfree = false?
