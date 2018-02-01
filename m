From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add setFunctionArgs lib function.
Date: Thu, 01 Feb 2018 00:05:30 +0000
Message-ID: <34466.c362113258@nixpkgs.nixlore.dev>
In-Reply-To: <34466@nixpkgs.nixlore.dev>
References: <34466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34466#issuecomment-362113258
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks correct and whatnot, but I'm not sure I care about cabal2nix making plain data enough to warrant the extra complexity? I rather get rid of callPackage and its eta-expansion-hostile ways.
