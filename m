From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 19 Nov 2020 18:29:04 +0000
Message-ID: <64319.c730557329@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-730557329
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't suppose there's some way to parse the output of a derivation to get a list of strings back as a Nix expression? Would be nice to add `compilerIncludeFlags` back into `flags`...

There is, it's called Import From Derivation (aka IFD), but we generally don't use this feature in nixpkgs and Hydra will not evaluate that at all.
