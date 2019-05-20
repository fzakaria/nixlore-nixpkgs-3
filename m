From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use Fedora's PulseAudio configuration
Date: Mon, 20 May 2019 12:00:51 +0000
Message-ID: <61746.c493956980@nixpkgs.nixlore.dev>
In-Reply-To: <61746@nixpkgs.nixlore.dev>
References: <61746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-493956980
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we should have this *fix* in nixpkgs.

There's lots of reports of issues with GDM and Pulseaudio upstream and it's of my opinion that this is
where they should be resolved.

* https://gitlab.gnome.org/GNOME/gdm/issues/487
* https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/673
* https://gitlab.gnome.org/GNOME/gdm/issues/486
* https://gitlab.gnome.org/GNOME/gdm/issues/485
* https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/667

Note that this actual fix, while documented in distro's wikis, I couldn't find it actually being implemented.
