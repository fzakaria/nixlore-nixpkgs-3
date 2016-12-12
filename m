From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cabal: enable multi-threaded builds with GHC 7.8.x or later"
Date: Mon, 12 Dec 2016 21:32:08 +0000
Message-ID: <4554.c266559143@nixpkgs.nixlore.dev>
In-Reply-To: <4554@nixpkgs.nixlore.dev>
References: <4554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4554#issuecomment-266559143
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti in the meantime, is it possible to expose "enableParallelBuilding" as an overridable option in the generic builder? I have a large project that I deploy frequently that would benefit greatly from this. Otherwise I could make a generic builder and use the `package.env` + `make` to build directly. Slightly annoying but not too bad.
