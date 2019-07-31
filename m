From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc debug RTS should not be stripped of debug symbols
Date: Wed, 31 Jul 2019 03:32:28 +0000
Message-ID: <63511.c516680053@nixpkgs.nixlore.dev>
In-Reply-To: <63511@nixpkgs.nixlore.dev>
References: <63511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63511#issuecomment-516680053
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dontStrip` will leave `ghc`, `ghc-pkg` and `hsc2hs` referencing the build compiler.
