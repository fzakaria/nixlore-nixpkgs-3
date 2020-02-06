From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsCache: Fix cross-compilation, use nativeBuildInputs
Date: Thu, 06 Feb 2020 09:22:42 +0000
Message-ID: <73344.c582810709@nixpkgs.nixlore.dev>
In-Reply-To: <73344@nixpkgs.nixlore.dev>
References: <73344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73344#issuecomment-582810709
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli is right, but the error happens with nixos' fontconfig module, right here
https://github.com/NixOS/nixpkgs/blob/ae94e8923240f7ff7e82abf4783ef4318b8c4464/nixos/modules/config/fonts/fontconfig.nix#L48-L69

Im unsure how to fix this
