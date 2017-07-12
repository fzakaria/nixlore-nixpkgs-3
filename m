From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to maintain a long-lived custom nixpkgs tree?
Date: Wed, 12 Jul 2017 08:54:03 +0000
Message-ID: <27312.c314699359@nixpkgs.nixlore.dev>
In-Reply-To: <27312@nixpkgs.nixlore.dev>
References: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312#issuecomment-314699359
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Thanks for the experience report!

I suppose this method mostly works for one-person projects. If you are rebasing your branch all the time then you don't have a stable history so other people can't fork and pull from you.

I am looking for a solution that allows me to collaborate with other people "downstream." It needs to be possible for other people to contribute to our tree and help to maintain it, much like the way the upstream nixpkgs master branch is maintained (except that downstream we will be making changes specifically to support one application.)
