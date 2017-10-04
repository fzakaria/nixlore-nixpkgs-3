From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Wed, 04 Oct 2017 09:15:21 +0000
Message-ID: <29955.c334096996@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334096996
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is the rpath issue with meson. See for example here
https://github.com/jtojnar/nixpkgs/blob/510eaa68ccee5b598363af866cade1b4a30b4972/pkgs/desktops/gnome-3/apps/gnome-calendar/default.nix

On 4 Oct 2017 11:07 am, "pasqui23" <notifications@github.com> wrote:

> It compiles but if I try to run deja-dup it give me this error:
> /home/pasquale/.nix-profile/bin/deja-dup: error while loading shared
> libraries: libgio-2.0.so.0: cannot open shared object file: No such file or
> directory
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334094976>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AArCY3M5BSOMju4hRX4aBJKk8oM78PCuks5so0rOgaJpZM4Ppkw->
> .
>
