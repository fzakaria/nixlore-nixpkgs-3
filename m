From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Fri, 24 Aug 2018 16:33:04 +0000
Message-ID: <45448.c415812723@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-415812723
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elm-interface-json seems a bit unmaintaned. I suggest just removing it untill they update to elm 0.19.

I tried getting a new elm-format ready with cabal2nix but I was running into dependency he'll because elm-format depends on a too old version of the `indent` package in its cabal and stack file Perhaps we could use stack2nix to create a build plan for elm-format?
