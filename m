From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add a callNode2nix similar to callCabal2nix
Date: Sun, 05 Apr 2020 13:53:01 +0000
Message-ID: <62219.c609420188@nixpkgs.nixlore.dev>
In-Reply-To: <62219@nixpkgs.nixlore.dev>
References: <62219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62219#issuecomment-609420188
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

callCabal2nix is just a convenience, what I am really interested in is to be able to generate a node environments based on vim plugin requirements. All the popular `coc-*` and all the markdown viewers involve node packages. Due to the difficulty of creating an environment from them, we are limited to build only tagged releases as opposed to from source, and even then I still have problems such as https://github.com/iamcco/markdown-preview.nvim/issues/168.
There is also https://github.com/NixOS/nixpkgs/pull/84225
