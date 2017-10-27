From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: all-cabal-hashes on release-17.09 is four months out of date
Date: Fri, 27 Oct 2017 01:41:59 +0000
Message-ID: <30832.c339848412@nixpkgs.nixlore.dev>
In-Reply-To: <30832@nixpkgs.nixlore.dev>
References: <30832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30832#issuecomment-339848412
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`all-cabal-hashes` is just a listing of the most recent packages on Hackage that allows developers to use `callHackage <name> <version>` elsewhere. I don't see how updating it would have any impact on stability. What do you think @peti?
