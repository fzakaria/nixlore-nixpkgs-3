From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Mon, 28 Sep 2020 22:28:00 +0000
Message-ID: <87895.c700316959@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-700316959
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first comment in https://github.com/NixOS/nixpkgs/pull/84233 should include everything relevant to my firefox setup, though most of that is only required for the pipewire functionality.

I use `pkgs.firefox` with `MOZ_ENABLE_WAYLAND=1` and that's about it.

@evils you don't disable Xwayland, by chance, do you?
