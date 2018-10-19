From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Fri, 19 Oct 2018 08:12:26 +0000
Message-ID: <23181.c431282164@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-431282164
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I will try this next as my host just confirmed that additional
interfaces cannot be assigned. Might even experiment with adding ipvlan
support to the NixOS networking config.

On Fri, 19 Oct 2018, 6:58 PM Jörg Thalheim, <notifications@github.com>
wrote:

> You can use networkd to create ipvlan devices:
> https://www.freedesktop.org/software/systemd/man/systemd.netdev.html
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-431278346>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAv4pwcudc1UZqI1mdl2t-JIVkvDETx0ks5umYYWgaJpZM4MME4W>
> .
>
