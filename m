From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal packaging: No way to build shared libraries
Date: Fri, 18 Oct 2013 16:53:11 +0000
Message-ID: <1084.c26611618@nixpkgs.nixlore.dev>
In-Reply-To: <1084@nixpkgs.nixlore.dev>
References: <1084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1084#issuecomment-26611618
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add a `enableShared` flag to the default Cabal builder which will allow us to build Haskell packages with shared library support. I'm not sure what would happen if we'd actually enable that flag in Nixpkgs, though.
