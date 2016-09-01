From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: "unable to decommit memory: Invalid argument"
Date: Thu, 01 Sep 2016 13:02:39 +0000
Message-ID: <18118.c244071561@nixpkgs.nixlore.dev>
In-Reply-To: <18118@nixpkgs.nixlore.dev>
References: <18118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18118#issuecomment-244071561
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> forcibly disabling that check in the configure script is the right way to go

OK. Does anyone have a patch ready that accomplishes this? The patch from https://ghc.haskell.org/trac/ghc/ticket/12495 goes a different route which doesn't feel ideal.
