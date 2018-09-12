From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Wed, 12 Sep 2018 09:45:23 +0000
Message-ID: <46534.c420583341@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-420583341
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR illustrates my concerns with cross-compilation support: it adds dozens of patches, special casing, extra build flags, pseudo-packages like `elf-header` etc., all to support a relatively obscure use case (namely macOS -> Linux cross-compilation). I mean, don't most macOS users just use VMs to build Linux stuff?
