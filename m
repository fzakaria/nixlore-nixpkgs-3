From: "NEMS1996" <NEMS1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on using haskell.compiler.ghcHEAD environment
Date: Thu, 24 Sep 2020 12:45:30 +0000
Message-ID: <14333.c698320876@nixpkgs.nixlore.dev>
In-Reply-To: <14333@nixpkgs.nixlore.dev>
References: <14333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14333#issuecomment-698320876
X-GitHub-Login: NEMS1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Managed to get the build to succeed by editing the Makefiles, not nixpkgs's problem.

Could you please tell me what changes have you done in your Makefile related to this.I am facing similar undefined reference errors which is making my work tedious.I am new to Makefiles too.Please dont mind if its a silly question.

Is there any heirarchy for -lrt,-lpthread and -lc flags to be followed in Makefile ?
