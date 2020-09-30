From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson overrides compiler, ignoring stdenv
Date: Wed, 30 Sep 2020 00:09:25 +0000
Message-ID: <58831.c701059041@nixpkgs.nixlore.dev>
In-Reply-To: <58831@nixpkgs.nixlore.dev>
References: <58831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58831#issuecomment-701059041
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Is removing the below workaround the only thing that needs to be done now? Or will individual package expressions have to be edited to accommodate this change? If we only need to remove the workaround, maybe someone can create a PR.

https://github.com/NixOS/nixpkgs/blob/703f052de185c3dd1218165e62b105a68e05e15f/pkgs/development/tools/build-managers/meson/default.nix#L66-L68
