From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A possible solution for screen tearing on nVidia
Date: Sat, 12 Feb 2022 18:05:32 +0000
Message-ID: <34977.c1037358056@nixpkgs.nixlore.dev>
In-Reply-To: <34977@nixpkgs.nixlore.dev>
References: <34977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34977#issuecomment-1037358056
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really obsoleted by Nvidia-on-Wayland; there's no point in trying to solve it on Xorg at this point.

To anyone who comes across this bug: At the present date, running Gnome on Wayland, with nixos-unstable, more or less just works. Try that.
