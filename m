From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5: 5.1.23 -> 5.1.25; remove update script for bot update
Date: Mon, 21 Dec 2026 00:47:02 +0000
Message-ID: <597903.c7897946211@nixpkgs.nixlore.dev>
In-Reply-To: <597903@nixpkgs.nixlore.dev>
References: <597903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597903#issuecomment-7897946211
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Arne Keller" ***@***.***> writes:

According to [logs](https://nixpkgs-update-logs.nixos.org/fcitx5/),
yes. Because the multiple packages update in the script with auto
commit, the bot never make pr on this package or other packages are
broken to disable this package update.

Nowadays, r-ryantm is strong enough to update each packages instead of a
script to update all of them manually.
I remove update script so that r-ryantm can create pr on fcitx5 itself.

> @FliegendeWurst commented on this pull request.
>
>
>
> On pkgs/by-name/fc/fcitx5/update.py:
>
> The bot uses this script for PRs?
