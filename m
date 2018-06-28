From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape fails with argument list too long
Date: Thu, 28 Jun 2018 14:26:56 +0000
Message-ID: <42093.c401053768@nixpkgs.nixlore.dev>
In-Reply-To: <42093@nixpkgs.nixlore.dev>
References: <42093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42093#issuecomment-401053768
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess 

1. I think @ericson2314 did introduce a regression when doing some haskell refactors. It would be great to track down the exact commit because I am running into the same thing.
2. #41420 will apply strictDeps to all haskell. This should fix your issue but we need more feedback on whether this breaks anything critical in Haskell-land.
