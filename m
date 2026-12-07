From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nvidiaBeta drivers (collision)
Date: Mon, 07 Dec 2026 13:49:17 +0000
Message-ID: <32792.c7484073463@nixpkgs.nixlore.dev>
In-Reply-To: <32792@nixpkgs.nixlore.dev>
References: <32792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32792#issuecomment-7484073463
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nvidiaBeta` video driver no longer exists in nixpkgs, and the collision came from setting an nvidia driver both through bumblebee and `services.xserver.videoDrivers`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
