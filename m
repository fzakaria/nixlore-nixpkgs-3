From: "fowlay" <fowlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfe fails to build
Date: Wed, 30 Dec 2015 13:36:38 +0000
Message-ID: <12001.c167999651@nixpkgs.nixlore.dev>
In-Reply-To: <12001@nixpkgs.nixlore.dev>
References: <12001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12001#issuecomment-167999651
X-GitHub-Login: fowlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the #11942 fix (by a quick-and-dirty edit in nixpkgs/pkgs/development/libraries/mesa/default.nix) - it seems to work fine.

The problem is a stopper for other packages as well, for example `nix-env -i emacs' fails in the same way on nixpkgs-unstable.
