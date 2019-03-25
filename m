From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] evince: enable all features
Date: Mon, 25 Mar 2019 16:17:26 +0000
Message-ID: <58259.c476270425@nixpkgs.nixlore.dev>
In-Reply-To: <58259@nixpkgs.nixlore.dev>
References: <58259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58259#issuecomment-476270425
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we wait with this until GNOME 3.32 is merged? The expression was
massively rewritten.

Moreover, we do not actually want Evince to depend on Nautilus, we would
need to move the module to a separate output as Deja Dup does, I think. See https://github.com/NixOS/nixpkgs/issues/32817

On Mon, 25 Mar 2019, 15:49 Gabriel Ebner, <notifications@github.com> wrote:

> The postscript fix needs to be backported to the release branch as well.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/58259#issuecomment-476230424>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AArCYzxFr7I2obmc3zuOvSY-Ihnh78_eks5vaOH5gaJpZM4cHEcv>
> .
>
