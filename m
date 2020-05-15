From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 15 May 2020 17:11:31 +0000
Message-ID: <87895.c629376855@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-629376855
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is basically what that package is doing.

On Fri, May 15, 2020, 5:46 PM evils <notifications@github.com> wrote:

> @colemickens <https://github.com/colemickens> on IRC mentioned
> pkgs.firefox + the env var MOZ_USE_WAYLAND should be the only wayland
> specific stuff applied to firefox
> <https://logs.nix.samueldr.com/nixos/2020-05-15#3463749>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-629327737>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAE365DX64QIHLTSHZZ74RTRRVPVPANCNFSM4NBVIYZQ>
> .
>
