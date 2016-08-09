From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package Glob (0.7.10) not building on OS X
Date: Tue, 09 Aug 2016 23:17:05 +0000
Message-ID: <17520.c238721433@nixpkgs.nixlore.dev>
In-Reply-To: <17520@nixpkgs.nixlore.dev>
References: <17520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17520#issuecomment-238721433
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was resolved in the package, with a [new version](https://github.com/Deewiant/glob/issues/5#issuecomment-238301569) (Glob-0.7.11) which builds on OS X. Those are the only changes in 0.7.11, so it should be safe to replace 0.7.10 with the new version.

I'd be happy to submit a pull request bumping the version in Nixpkgs, but I'm not entirely certain how to do that.
