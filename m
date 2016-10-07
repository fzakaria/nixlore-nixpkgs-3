From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Fri, 07 Oct 2016 23:51:24 +0000
Message-ID: <18067.c252386372@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-252386372
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc` should be fixed but I'm going to wait for it to hit the unstable channel before I check it off. Once it's in the store, I think we can start using a "gccStdenv" for lots of the packages above that are still failing.
