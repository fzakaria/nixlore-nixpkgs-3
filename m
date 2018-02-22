From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a lisp package in lispPackages doesn't make the package's asd files available to ASDF
Date: Thu, 22 Feb 2018 16:40:13 +0000
Message-ID: <35306.c367741390@nixpkgs.nixlore.dev>
In-Reply-To: <35306@nixpkgs.nixlore.dev>
References: <35306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35306#issuecomment-367741390
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Excellent!

How do other compiler toolchains work?  Do they have an unwrapped compiler and a wrapped compiler?  I mean, at some level they must have an unwrapped compiler (gotta wrap something!), but is the unwrapped compiler exposed as a top-level package like SBCL?  I'm still pretty new to nix -- sorry if this is a basic question.
