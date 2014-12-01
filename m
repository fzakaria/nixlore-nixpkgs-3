From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github does not highlight Nix anymore
Date: Mon, 01 Dec 2014 00:09:08 +0000
Message-ID: <5109.c65007006@nixpkgs.nixlore.dev>
In-Reply-To: <5109@nixpkgs.nixlore.dev>
References: <5109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5109#issuecomment-65007006
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TextMate format is at https://gist.github.com/wmertens/ee3da82fd179549875ac

Tested it with the .nix files in the tests for Nix and with a bunch of nixpkgs files. It absorbs everything and marks illegal things as illegal. (unfortunately it's not 100% a parser because regex highlighting is not a proper state machine).
