From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nix-repl: Remove"
Date: Wed, 15 Aug 2018 13:05:26 +0000
Message-ID: <44903.c413191355@nixpkgs.nixlore.dev>
In-Reply-To: <44903@nixpkgs.nixlore.dev>
References: <44903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44903#issuecomment-413191355
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat This doesn't have much to do with this change though (and just renaming it will still break everybody's nix files that refer to `nix-repl`)

@edolstra Can you elaborate why you are against this revert?
