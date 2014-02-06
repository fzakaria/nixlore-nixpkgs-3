From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ocaml oasis
Date: Thu, 06 Feb 2014 21:53:25 +0000
Message-ID: <1643.c34376569@nixpkgs.nixlore.dev>
In-Reply-To: <1643@nixpkgs.nixlore.dev>
References: <1643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1643#issuecomment-34376569
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm getting ...

```
building
W: Field 'ocaml_version_ge_4_00_0' is not set: Cannot satisfy version constraint on ocaml: >= 4.00.0 (version: 3.12.1)
E: OCaml version 3.12.1 doesn't match version constraint >= 4.00.0
E: Failure("1 configuration error")
builder for `/nix/store/8vkq2hwkc3cmabblzavm573r7cim6jcw-ocaml-typeconv-109.60.01.drv' failed with exit code 1
cannot build derivation `/nix/store/1h1yj4h0am57i38z3kgkcrxy5ki7x76w-ocaml-oasis-0.4.1.drv': 1 dependencies couldn't be built
error: build of `/nix/store/1h1yj4h0am57i38z3kgkcrxy5ki7x76w-ocaml-oasis-0.4.1.drv' failed
```

... when trying to build ocamlPackages.ocaml_oasis. am i missing something?
