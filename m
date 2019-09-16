From: "luc-tielen" <luc-tielen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 8.8.1 haskell package set refers to undefined variables
Date: Mon, 16 Sep 2019 19:26:49 +0000
Message-ID: <68879.c531922216@nixpkgs.nixlore.dev>
In-Reply-To: <68879@nixpkgs.nixlore.dev>
References: <68879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68879#issuecomment-531922216
X-GitHub-Login: luc-tielen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same problem and tried fixing it: https://github.com/NixOS/nixpkgs/pull/68935
This probably needs some cleaning up, but it can build ghc881.
