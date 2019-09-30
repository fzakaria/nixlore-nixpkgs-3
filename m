From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: init at 0.1.5
Date: Mon, 30 Sep 2019 03:12:17 +0000
Message-ID: <69020.c536383633@nixpkgs.nixlore.dev>
In-Reply-To: <69020@nixpkgs.nixlore.dev>
References: <69020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69020#issuecomment-536383633
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review builds it fine but at runtime I get
`GnvimScroll error: NeovimError(0, "Vim(call):E117: unknown function : gnvim#cursor_tooltip#hide")`
`echo $GNVIM_RUNTIME_PATH` returned nothing, you might need to add it to the wrapper as explained in the README.
