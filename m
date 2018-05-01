From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Tue, 01 May 2018 03:00:38 +0000
Message-ID: <39646.c385588124@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-385588124
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin https://github.com/NixOS/nixpkgs/pull/33368/files this has some ideas to that affect. I think I almost rather go straight to @angerman's thing of building components separately though. That change is long-overdue, and I'd love to make a major push on it for 18.09.
