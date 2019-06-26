From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.13.3 -> 0.14.0
Date: Wed, 26 Jun 2019 20:17:35 +0000
Message-ID: <62095.rc297848351@nixpkgs.nixlore.dev>
In-Reply-To: <62095.rc287608684@nixpkgs.nixlore.dev>
References: <62095@nixpkgs.nixlore.dev> <62095.rc287608684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62095#discussion_r297848351
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -67,18 +67,6 @@ buildPythonApplication rec {
> [...]
> -    })
> -    (fetchpatch {
> -      # fixup of previous patch
> -      name = "macos-symlink-2";
> -      url = https://github.com/kovidgoyal/kitty/commit/af2c9a49b1ad31e94242295d88598591623fbf11.patch;
> -      sha256 = "0k3dmgbvmh66j8k3h8dw6la6ma6f20fng6jjypy982kxvracsnl5";
> -    })
> -    ./macos-10.11.patch

This change was not merged. The pull request was rejected because kovidgoyal is not interested in providing support for more than 2-3 macOS versions. But I don't think anyone complained about this being broken on macOS 10.11 (I could be wrong though).
