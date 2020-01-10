From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ormolu is broken
Date: Fri, 10 Jan 2020 16:11:36 +0000
Message-ID: <76638.c573099216@nixpkgs.nixlore.dev>
In-Reply-To: <76638@nixpkgs.nixlore.dev>
References: <76638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76638#issuecomment-573099216
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I should have opened the PR against the haskell-updates branch. But seeing that peti merged the PR already, this should be fixed in master.

It is my understanding that the package will be marked unbroken automatically once hackage-package.nix is re-generated, so I am closing this. Feel free to reopen if there is something to be done still! :)
