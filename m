From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure that we can evaluate the platform attribute of ocaml packages.
Date: Mon, 14 Mar 2016 11:15:04 +0000
Message-ID: <13897.c196263148@nixpkgs.nixlore.dev>
In-Reply-To: <13897@nixpkgs.nixlore.dev>
References: <13897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13897#issuecomment-196263148
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I believe it’s a waste to make hydra build these very old OCaml compilers, and that you should add a `hydraPlatforms = [];` to the `meta` attribute set.
