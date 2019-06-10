From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.insert-ordered-containers: fix build
Date: Mon, 10 Jun 2019 05:42:16 +0000
Message-ID: <62903.c500298276@nixpkgs.nixlore.dev>
In-Reply-To: <62903@nixpkgs.nixlore.dev>
References: <62903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62903#issuecomment-500298276
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep didn't realize your commit removed the patch. For some reason home-manager didn't build with your patch, I have to investigate... tried to build just haskellPackages.insert-ordered-containers and it looked good. I am not confident enough in haskell to merge it but looks good.
