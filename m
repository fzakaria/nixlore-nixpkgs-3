From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Mon, 06 Aug 2018 03:21:18 +0000
Message-ID: <44181.c410578137@nixpkgs.nixlore.dev>
In-Reply-To: <44181@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#issuecomment-410578137
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Added comments.

> Ah, I mean some test that runs a simple build with bazel to check if it actually runs, not just builds.

We already do that by building and running the example tests: https://github.com/NixOS/nixpkgs/blob/4c45016c29ef79afde4e0b34adb94495cc1ca292/pkgs/development/tools/build-managers/bazel/default.nix#L142
