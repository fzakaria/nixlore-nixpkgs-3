From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_rpc: init at 5.9.0
Date: Wed, 18 Sep 2019 06:19:41 +0000
Message-ID: <68958.c532537295@nixpkgs.nixlore.dev>
In-Reply-To: <68958@nixpkgs.nixlore.dev>
References: <68958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68958#issuecomment-532537295
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @vbgl! Just to clarify (because I'm going to contribute more derivations of OCaml packages for sure): I've taken the build inputs from here https://github.com/mirage/ocaml-rpc/blob/2525190d7c95c4ad19f90e0d90796a59fa320847/ppx_deriving_rpc.opam#L14, is this a right thing to do? For example, in the suggested patch there is no `ppx_tools`, is that correct? (I've updated the PR)
