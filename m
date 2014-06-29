From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal GHC 7.8.2 nix expression fails on OS X (hscolour has problems)
Date: Sun, 29 Jun 2014 19:07:32 +0000
Message-ID: <3129.c47468530@nixpkgs.nixlore.dev>
In-Reply-To: <3129@nixpkgs.nixlore.dev>
References: <3129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3129#issuecomment-47468530
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is stopping me doing almost everything with 7.8.2 on OS X. The `hyperlinkSource = false` fix works if you have no haskell dependencies, otherwise doesn't help.
