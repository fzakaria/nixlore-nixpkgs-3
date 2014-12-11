From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updated haskell-wreq to 0.3.0
Date: Thu, 11 Dec 2014 12:33:22 +0000
Message-ID: <5293.c66612686@nixpkgs.nixlore.dev>
In-Reply-To: <5293@nixpkgs.nixlore.dev>
References: <5293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5293#issuecomment-66612686
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see at least one package requires wreq-0.2.\* - is it better to create a wreq 0.2 expression for packages that need it or try see if they compile with 0.3.0 and patch their cabal dependencies?
