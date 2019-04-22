From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use ql2nix in nixpkgs
Date: Mon, 22 Apr 2019 07:25:03 +0000
Message-ID: <60003.c485349811@nixpkgs.nixlore.dev>
In-Reply-To: <60003@nixpkgs.nixlore.dev>
References: <60003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60003#issuecomment-485349811
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem with StumpWM was that a proper and customisable build of a binary build was just not there. I think the most popular packages are more likely to have a saner build system, so I guess I could bump lispPackages from time to time (and there is a chance that our approach would allow to eventually provide most of the functionality that Quickref now does weirdly), but indeed a good fully-ql-based approach is very welcome!
