From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package Glob (0.7.10) not building on OS X
Date: Fri, 05 Aug 2016 22:13:10 +0000
Message-ID: <17520.c237978381@nixpkgs.nixlore.dev>
In-Reply-To: <17520@nixpkgs.nixlore.dev>
References: <17520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17520#issuecomment-237978381
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit more experimentation, I suspect the problem comes up because Glob's cabal file behaves differently on OS X because file names are case insensitive. I wrote more details on the [issue in the other repo](https://github.com/Deewiant/glob/issues/5).
