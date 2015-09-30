From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 30 Sep 2015 18:02:18 +0000
Message-ID: <287.c144492407@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-144492407
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm using scheme-context. `context --generate` searches `/nix/store` without TEXMF set. However, setting TEXMF breaks bibtex in context (I'm not sure why), and `BSTINPUTS=$TEXMF/share/texmf/bibtex/bst/context` fixes it.
