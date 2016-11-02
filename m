From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksysguard: Add required qtwebkit dependency.
Date: Wed, 02 Nov 2016 12:10:39 +0000
Message-ID: <20066.c257847103@nixpkgs.nixlore.dev>
In-Reply-To: <20066@nixpkgs.nixlore.dev>
References: <20066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20066#issuecomment-257847103
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that it incidentally works in master due to the dependency being
propagated from some other dependency. See the latest build log from 16.09:

https://hydra.nixos.org/build/42779849/log/raw

As you can see there is a warning about qt webkit missing, and only
ksysguardd is built.

On Wed, Nov 2, 2016 at 12:51 PM, Frederik Rietdijk <notifications@github.com

> wrote:
>
> $ nix-shell -p kde5.ksysguard --run ksysguard gives me a working GUI.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/20066#issuecomment-257843318, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/ACgTsRmJv1j6SD_EvvKs3bAUOv7u3pRxks5q6Hk7gaJpZM4Kmggq
> .
