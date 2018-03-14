From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 03:15:18 +0000
Message-ID: <36881.c372891038@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372891038
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko
> provide better abstraction layer that is useful in many situations

What situations?

You see, I find it strange that "the common user" supposedly wants pure DRI (Wayland, which is a library) instead of X11 (which is a daemon) and, at the same time, a sound daemon (be it PA, jack or sndiod) instead of some common library API.

I agree that both sound daemons and X11 have their uses, but why would you want any of them on a normal laptop I have no idea.
