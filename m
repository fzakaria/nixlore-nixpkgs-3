From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polari: unbreak
Date: Wed, 12 Jul 2017 12:57:06 +0000
Message-ID: <27320.c314760870@nixpkgs.nixlore.dev>
In-Reply-To: <27320@nixpkgs.nixlore.dev>
References: <27320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27320#issuecomment-314760870
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message is caused by #16327 and it should not affect functionality. I
need to figure out how to debug the app.

On 12 July 2017 at 12:26, Jörg Thalheim <notifications@github.com> wrote:

> Do I need gnome to run this application?
>
> $ polari
> ** (org.gnome.Polari:9543): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
> $
>
> it exits with just this message from my awesome wm session.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27320#issuecomment-314721102>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AArCY98YOovtRDDBjuQwrCWZn1EnHCvNks5sNJ9XgaJpZM4OVHXL>
> .
>
