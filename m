From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Mon, 17 Oct 2022 10:41:44 +0000
Message-ID: <17126.c1280656020@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-1280656020
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be nice to have them shown, but with an easy to notice warning.
For example:

* in search.nixos.org, "Unfree" could have a red background.
  Examples of unfree packages in repos that already do this:
  * https://web.archive.org/web/20221017103706/https://f-droid.org/en/packages/org.mozilla.fennec_fdroid/
  * https://web.archive.org/web/20221017103713/https://content.minetest.net/packages/jp/xdecor/
* In `nix search`, there could be a red "unfree" text next to the version, like this:
  ```
  * legacyPackages.x86_64-linux.zoom-us (5.11.10.4400) (unfree)
  ```
