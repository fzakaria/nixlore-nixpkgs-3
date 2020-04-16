From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: Refactor `lib` and expression for related packages
Date: Thu, 16 Apr 2020 08:14:10 +0000
Message-ID: <85324.c614489419@nixpkgs.nixlore.dev>
In-Reply-To: <85324@nixpkgs.nixlore.dev>
References: <85324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85324#issuecomment-614489419
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail on darwin:

```
post-installation fixup
rewriting symlink /nix/store/xip6y50237a9izbj45fr8pj6wjnd0wvb-node_elm-xref-4.1.0/bin to be relative to /nix/store/xip6y50237a9izbj45fr8pj6wjnd0wvb-node_elm-xref-4.1.0
patching script interpreter paths in /nix/store/xip6y50237a9izbj45fr8pj6wjnd0wvb-node_elm-xref-4.1.0
error: build of '/nix/store/j28s5jgyqpilk8c36f7ksq5k93c34rny-node_create-elm-app-4.2.4.drv' failed
``
