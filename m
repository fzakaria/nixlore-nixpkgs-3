From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on 10.13 (backport to 17.03)
Date: Mon, 31 Jul 2017 07:44:22 +0000
Message-ID: <27630.c318993338@nixpkgs.nixlore.dev>
In-Reply-To: <27630@nixpkgs.nixlore.dev>
References: <27630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27630#issuecomment-318993338
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this has been a disaster on Hydra, due to libc++abi failing to build: https://hydra.nixos.org/eval/1378816
