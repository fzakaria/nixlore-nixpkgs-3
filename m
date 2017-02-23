From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: r-modules/generate-shell.nix is missing wget
Date: Thu, 23 Feb 2017 13:44:15 +0000
Message-ID: <19530.c281994676@nixpkgs.nixlore.dev>
In-Reply-To: <19530@nixpkgs.nixlore.dev>
References: <19530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19530#issuecomment-281994676
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a good idea to fix the missing wget dependency regardless of using `nix-shell --pure`?

EDIT: Submitted PR, also fixing another detail.
