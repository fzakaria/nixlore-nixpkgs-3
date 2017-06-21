From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation for quicklisp packages
Date: Wed, 21 Jun 2017 20:29:17 +0000
Message-ID: <26747.c310195744@nixpkgs.nixlore.dev>
In-Reply-To: <26747@nixpkgs.nixlore.dev>
References: <26747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26747#issuecomment-310195744
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I have added some minimal `README.txt` and also updated Quicklisp and fixed stuff I should have fixed a couple of months ago. 

2. I have tried adding pgloader… it has a `Makefile` with tests that also wants to build an executable, so it would be nice to use it; but the `Makefile` wants to just download Quicklisp from upstream website during the build and install a private copy of dependencies; that is unfortunate. So far I have added the package (just to pin the dependencies, if nothing else) which fails; what do you know about its build system?
