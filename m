From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoqt: use qt5's mkDerivation
Date: Wed, 08 Jan 2020 00:55:37 +0000
Message-ID: <76433.c571842039@nixpkgs.nixlore.dev>
In-Reply-To: <76433@nixpkgs.nixlore.dev>
References: <76433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76433#issuecomment-571842039
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Could I get another review on this?
> And is there anything I can do to help backport to stable?

Your pinged helped a lot :+1: 

I've merged your pull request, and I've backported the change to stable in
* 904494c4435bae367c75cbb33cd77666a7c5bd96

If you'd like to submit a backport pull request to nixpkgs, see the following documentation
* https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches

In this case, it was necessary because the binaries could not execute properly at all on stable.
