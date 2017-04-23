From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error in texlive-combined-2016
Date: Sun, 23 Apr 2017 22:44:08 +0000
Message-ID: <25061.c296494406@nixpkgs.nixlore.dev>
In-Reply-To: <25061@nixpkgs.nixlore.dev>
References: <25061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25061#issuecomment-296494406
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -E 'with import <nixpkgs> {}; texlive.combined.scheme-medium'` and `
nix-build -E 'with import <nixpkgs> {}; texlive.combine {inherit (texlive) scheme-medium;}'` both work for me.

- System: 17.03.981.a7ebf59aa7 (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1033.99dfb6dce3"
