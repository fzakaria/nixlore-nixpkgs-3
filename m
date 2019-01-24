From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] all-packages.nix: Use pkgs ("self") instead of res (next stage super)
Date: Thu, 24 Jan 2019 11:12:07 +0000
Message-ID: <51527.c457159920@nixpkgs.nixlore.dev>
In-Reply-To: <51527@nixpkgs.nixlore.dev>
References: <51527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51527#issuecomment-457159920
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Not sure what you mean. There's a `with pkgs;` at the very top of all-packages.nix so everything is in scope already and you don't need to use `pkgs.`. It's what is being done in the rest of that file as well.
