From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 31 Dec 2017 13:00:19 +0000
Message-ID: <33057.c354602528@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-354602528
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `-qas` works as expected the change to `nix-env` turns out to be pretty trivial, see NixOS/nix#1771.
