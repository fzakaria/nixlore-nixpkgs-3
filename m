From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: add examples of overriding attrsets and functions
Date: Tue, 09 May 2017 13:50:39 +0000
Message-ID: <5725.c300170512@nixpkgs.nixlore.dev>
In-Reply-To: <5725@nixpkgs.nixlore.dev>
References: <5725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5725#issuecomment-300170512
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this obsolete because of overlays?

Overlays extend the `packageOverrides` mechanism to encompass the whole of `pkgs`.
There has also been an improvement of `overrideDerivation`, `overrideAttrs`.

It might be nice to update my cheatsheet, but afaik the manual has improved a bit (I think?).
