From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATK gobject introspection broken on macOS
Date: Wed, 16 May 2018 18:25:07 +0000
Message-ID: <40599.c389618637@nixpkgs.nixlore.dev>
In-Reply-To: <40599@nixpkgs.nixlore.dev>
References: <40599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40599#issuecomment-389618637
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try building `atk` with `meson` without [these patches](https://github.com/NixOS/nixpkgs/blob/136f1c470665a9328bb4120f3a4d9af774dadb2d/pkgs/development/tools/build-managers/meson/default.nix#L30-L45) and `gobjectIntrospection` without [this patch](https://github.com/NixOS/nixpkgs/blob/136f1c470665a9328bb4120f3a4d9af774dadb2d/pkgs/development/libraries/gobject-introspection/default.nix#L42-L45)?
