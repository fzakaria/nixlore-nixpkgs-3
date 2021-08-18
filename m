From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] rstudio is broken
Date: Wed, 18 Aug 2021 15:07:40 +0000
Message-ID: <85921.c901194197@nixpkgs.nixlore.dev>
In-Reply-To: <85921@nixpkgs.nixlore.dev>
References: <85921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85921#issuecomment-901194197
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was on the following system:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre252083.2deeb58f494 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"musnix, nixos-21.05pre276379.266dc8c3d05, nixos-hardware"`
 - channels(turion): `"nixpkgs-21.11pre297902.e8597594274, home-manager"`
 - nixpkgs: `/home/turion/.nix-defexpr/channels/nixpkgs`

So it turns out that my error message does not apply as it is not 20.03.

On current master it works for me though! So I believe this issue should be closed since 20.03 is end of life.
