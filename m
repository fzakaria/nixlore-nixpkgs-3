From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Fri, 17 Apr 2015 18:33:55 +0000
Message-ID: <7431.c94047139@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94047139
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing: Is `emacsWithPackages` mandatory? I patched our Emacs some time ago to automatically search each entry in `NIX_PROFILES` so we should be able to just install packages via `nix-env` or `environment.systemPackages`. 

Package collisions aside - I think we should support both.
