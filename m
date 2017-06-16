From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.utop: allow utop to locate topfile
Date: Fri, 16 Jun 2017 12:30:10 +0000
Message-ID: <26599.c309014121@nixpkgs.nixlore.dev>
In-Reply-To: <26599@nixpkgs.nixlore.dev>
References: <26599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26599#issuecomment-309014121
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just see this now, but I don't really see the point, as afaik `utop` directly uses `ocamlfind` without relying on `topfind`, and this already works with nix
