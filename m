From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dune: 1.9.2 -> 1.10.0
Date: Fri, 14 Jun 2019 13:56:41 +0000
Message-ID: <62256.c502119073@nixpkgs.nixlore.dev>
In-Reply-To: <62256@nixpkgs.nixlore.dev>
References: <62256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62256#issuecomment-502119073
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've replaced `jbuilder` in camomile, and removed the `META.*` files in `sqlexpr` and `lwt_camlp4`  which seems to be enough

@GrahamcOfBorg build ocamlPackages.camomile ocamlPackages.sqlexpr ocamlPackages.lwt_camlp4 virt-top
