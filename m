From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.elpi: 1.10.2 -> 1.11.0
Date: Wed, 03 Jun 2020 13:25:02 +0000
Message-ID: <87711.c638194857@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711#issuecomment-638194857
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hum, then you can probably call dune and only keep the `elpi` binary (no other binary in $out/bin)

@gares, the contents of `$out/bin` is `elpi`, `ppxfindcache_deriving_std` and `ppxfindcache_elpi_trace_deriving_std`.
If I try to remove anything, `coq-elpi` does not compile anymore. Is it normal?
