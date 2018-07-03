From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 20:20:00 +0000
Message-ID: <42932.c402280612@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402280612
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, both ways will be visible in nix-shell, which may be as undesirable as hardening was before #28029.

I fail to get the meaning out of this sentence.

> The only difference is that export also sets the variable for the current shell and for future programs.

Learned something new :D

I'll put the export in `stdenv` then
