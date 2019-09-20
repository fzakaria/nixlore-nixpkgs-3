From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_rpc: init at 5.9.0
Date: Fri, 20 Sep 2019 05:58:27 +0000
Message-ID: <68958.c533418390@nixpkgs.nixlore.dev>
In-Reply-To: <68958@nixpkgs.nixlore.dev>
References: <68958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68958#issuecomment-533418390
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here `ppx_tools` is implicitly brought by `ppx_deriving`. Adding it explicitly to the `buildInputs` of this package is up to you. I don’t have a strong opinion about this: I tend to prefer minimality.
