From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: dont inconditionnally include glibc
Date: Mon, 06 Aug 2018 09:24:16 +0000
Message-ID: <44538.c410645462@nixpkgs.nixlore.dev>
In-Reply-To: <44538@nixpkgs.nixlore.dev>
References: <44538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44538#issuecomment-410645462
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to be it. Swapping the default to true at https://github.com/NixOS/nixpkgs/blob/6820e2f0dd16104961d6fc7e8e38846807159c4e/pkgs/development/libraries/glibc/common.nix#L30 fixes it (still compiling though)
