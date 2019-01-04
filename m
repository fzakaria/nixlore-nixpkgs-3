From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Fri, 04 Jan 2019 00:57:29 +0000
Message-ID: <21860.c451326170@nixpkgs.nixlore.dev>
In-Reply-To: <21860@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#issuecomment-451326170
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there's these configurations to adapt too?

*  https://gitlab.gnome.org/GNOME/gdm/blob/master/data/pam-lfs/gdm-fingerprint.pam
*  https://gitlab.gnome.org/GNOME/gdm/blob/master/data/pam-lfs/gdm-pin.pam
*  https://gitlab.gnome.org/GNOME/gdm/blob/master/data/pam-lfs/gdm-smartcard.pam
