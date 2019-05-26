From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.13.3 -> 0.14.0
Date: Sun, 26 May 2019 18:10:32 +0000
Message-ID: <62095.rc287608684@nixpkgs.nixlore.dev>
In-Reply-To: <62095.patch.567defecde2b@nixpkgs.nixlore.dev>
References: <62095@nixpkgs.nixlore.dev> <62095.patch.567defecde2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62095#discussion_r287608684
X-GitHub-Login: rvolosatovs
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

this change was merged in https://github.com/kovidgoyal/kitty/pull/1430
