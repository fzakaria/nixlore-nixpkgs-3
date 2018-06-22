From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages are installing "LICENSE" in /share/doc
Date: Fri, 22 Jun 2018 10:39:17 +0000
Message-ID: <35024.c399400898@nixpkgs.nixlore.dev>
In-Reply-To: <35024@nixpkgs.nixlore.dev>
References: <35024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35024#issuecomment-399400898
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem we have moving that file into a less generic location is that we don't know its name. These files are by no means always called "LICENSE"; it might as well be "COPYING" or whatever.

I'll check whether it's easy to make Cabal put those files into a better location from the outset.
