From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Wed, 18 Apr 2018 20:16:31 +0000
Message-ID: <34084.c382515163@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-382515163
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I'm working on it, but right now I can't test it as I run Wayland
on my laptop (and it doesn' seem to support it), and I don't have enough
RAM to test it in VM w\ Xorg.

On Sun, 15 Apr 2018 at 12:38 Jan Tojnar <notifications@github.com> wrote:

> Sorry, did not finish the comment. The module cannot update Nix store
> since it is immutable and it probably would not be very safe. Instead the
> SUID file is placed to /run/wrappers/bin so you need to use this path in
> the derivation instead of $out/bin.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-381393138>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ARnLUzNOdMAH4DXFmQ97OkOV6T-n-t0Pks5toxUxgaJpZM4RlgyW>
> .
>
--
С уважением,
ученик МБОУ "Гимназия №2 "Квантор"
Бантьев Александр <balsoft@yandex.ru> <balsoft75@gmail.com>
--
Best regards,
Alexander Bantyev aka balsoft <balsoft@yandex.ru> <balsoft75@gmail.com>
