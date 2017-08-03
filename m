From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: refactor needless quoting of homepage meta attribute
Date: Thu, 03 Aug 2017 01:44:26 +0000
Message-ID: <27809.c319844708@nixpkgs.nixlore.dev>
In-Reply-To: <27809@nixpkgs.nixlore.dev>
References: <27809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809#issuecomment-319844708
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dammit, this is the opposite direction I was hoping we'd go :frowning: Lots of us in the community think the magic URI/URL syntax in Nix is a wart and would like to move away from it, so I quote all URLs in my packages precisely because I want to make it easier for us to eventually ditch the special cases in the Nix grammar.

FWIW, that's _exactly_ my stance as well. Nixpkgs has had some issues in the past where the ambiguity between functions (`x:y: <body>`) and unquoted URLs caused hard to track problems. Sadly, I can't recall which commits.
