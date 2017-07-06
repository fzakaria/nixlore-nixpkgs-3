From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gambit and gerbil
Date: Thu, 06 Jul 2017 12:23:01 +0000
Message-ID: <26947.c313380717@nixpkgs.nixlore.dev>
In-Reply-To: <26947@nixpkgs.nixlore.dev>
References: <26947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26947#issuecomment-313380717
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While gambit *can* be built with a cross-compiler, the current package won't build if you do. Moreover, you'd need to be able to tell that that the dependency on the bootstrap package was a native dependency, not a target dependency.

As for gerbil, I suppose it also could be built with a cross-compiler, but then I might need both a native gambit *and* a target gambit, *and* a cross gambit. That's getting complicated.
