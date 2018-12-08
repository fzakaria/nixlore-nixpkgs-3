From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel tries to recompile when building system from nix-shell
Date: Sat, 08 Dec 2018 11:25:03 +0000
Message-ID: <51681.c445452106@nixpkgs.nixlore.dev>
In-Reply-To: <51681@nixpkgs.nixlore.dev>
References: <51681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51681#issuecomment-445452106
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than that, would really like to see `shellInputs` derivation attribute that is lazily evaluated in build context, and merged into `nativeBuildInputs` in shell context.
