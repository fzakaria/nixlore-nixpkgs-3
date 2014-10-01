From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Isabelle 2014 does not build on Linux
Date: Wed, 01 Oct 2014 04:02:57 +0000
Message-ID: <4338.c57416444@nixpkgs.nixlore.dev>
In-Reply-To: <4338@nixpkgs.nixlore.dev>
References: <4338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4338#issuecomment-57416444
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2013 tarball isn't there anymore, and the 2014 Linux tarball now expects a whole lot of dependencies to come from within the "contrib" directory.  I was able to get it to use Nix's JDK, but I'm having difficulty getting it to work with Nix's polyml.
