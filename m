From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing dependencies in Haskell environment for clash-prelude
Date: Sun, 29 Nov 2015 22:40:11 +0000
Message-ID: <11334.c160478527@nixpkgs.nixlore.dev>
In-Reply-To: <11334@nixpkgs.nixlore.dev>
References: <11334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11334#issuecomment-160478527
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I had forgotten the `.env` in my `nix-shell` invocation. Out of curiosity, know why it makes such a difference? I thought the differences between the shell environment and normal derivation were minimal/uninteresting.
