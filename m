From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update strings.nix
Date: Sun, 08 Nov 2015 11:42:05 +0000
Message-ID: <10877.c154809335@nixpkgs.nixlore.dev>
In-Reply-To: <10877@nixpkgs.nixlore.dev>
References: <10877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10877#issuecomment-154809335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect that the result is "\"foobar\"", but it's not.

I'm very certain that function isn't meant to do concatenation. It was created more as a refactoring in  #2883. Context is roughly about whether a string "depends" on a path from nix store (e.g. contains a path from it).
