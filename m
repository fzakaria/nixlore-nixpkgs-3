From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure Global Cursor Theme - Breeze, Paper, etc...
Date: Wed, 04 Mar 2026 20:38:10 +0000
Message-ID: <22652.c4000138167@nixpkgs.nixlore.dev>
In-Reply-To: <22652@nixpkgs.nixlore.dev>
References: <22652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22652#issuecomment-4000138167
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made an initial implementation of this feature: https://github.com/NixOS/nixpkgs/pull/496672

So far, the module is implemented for the following greeters:

- [GDM](https://gitlab.gnome.org/GNOME/gdm)
- [SDDM](https://github.com/sddm/sddm)
- [LightDM](https://github.com/ubuntu/lightdm)
  - [LightDM GTK Greeter](https://github.com/Xubuntu/lightdm-gtk-greeter)
  - [Slick-Greeter](https://github.com/linuxmint/slick-greeter)
- [DankMaterialShell greeter](https://danklinux.com/docs/dankgreeter)

Feedback are welcome!
