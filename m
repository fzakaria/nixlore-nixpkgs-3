From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-terminal: add missing gsettings schema dependency
Date: Wed, 31 Oct 2018 03:03:39 +0000
Message-ID: <49496.c434544788@nixpkgs.nixlore.dev>
In-Reply-To: <49496@nixpkgs.nixlore.dev>
References: <49496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49496#issuecomment-434544788
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running xfce4-terminal in xmonad. I don't use xfce as a DE, but do
use some xfce apps independently.

On Tue, Oct 30, 2018, 7:43 PM volth <notifications@github.com> wrote:

> Currently, iif you open xfce4-terminal, open "Preferences" and close the
> preferences window, all your xfce4-terminals will crash with the error:
> GLib-GIO-ERROR **: 18:49:55.854: No GSettings schemas are installed on the
> system
>
> Do you use XFCE or run xfce4-terminal from another DE or windows manager?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/49496#issuecomment-434510937>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AHFpRk8VtgQRXDmnYK8iF-nxPJUuZvTbks5uqOQMgaJpZM4YDB9D>
> .
>
