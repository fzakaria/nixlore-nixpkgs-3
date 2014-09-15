From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation returns a derivation without .override capability
Date: Mon, 15 Sep 2014 16:23:32 +0000
Message-ID: <4017.c55615977@nixpkgs.nixlore.dev>
In-Reply-To: <4017@nixpkgs.nixlore.dev>
References: <4017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4017#issuecomment-55615977
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that using `overrideDerivation` is generally a bad idea since it breaks abstraction.
