From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zim pkg fails to start -
Date: Wed, 21 Jan 2015 11:02:13 +0000
Message-ID: <4786.c70819274@nixpkgs.nixlore.dev>
In-Reply-To: <4786@nixpkgs.nixlore.dev>
References: <4786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4786#issuecomment-70819274
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem since some time. My `XDG_DATA_DIRS` is:

```
/nix/store/szc6nb8vnf7bxpwjbzl1anzn7pfasafa-gsettings-desktop-schemas-3.12.2/share/gsettings-schemas/gsettings-desktop-schemas-3.12.2:/nix/store/850ckfidvg48a4b4ysq6f0xx83vwaf8b-gtk+3-3.12.2/share/gsettings-schemas/gtk+3-3.12.2:/home/bob/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```
