From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Mon, 03 Jun 2019 17:35:22 +0000
Message-ID: <61348.c498353489@nixpkgs.nixlore.dev>
In-Reply-To: <61348@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#issuecomment-498353489
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar This is one of possible solutions for this. I'll invest some more time to see if it's possible, cause i've never tried to build qtc with qt version of llvm. I'm still have little experience with nix expressions, but, hopefully, i won't need to to write them from scratch. I'd like to have some advice on:
- Where should .nix files for this fork reside (`pkgs/development/compilers/` is the location that i have in mind)? And how should i name it?
- Is it ok to override llvm,clang, etc... for this fork (I think it should be able to build just fine with just src attribute override) or should i use some different approach?
