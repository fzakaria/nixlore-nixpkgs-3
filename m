From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulties installing kdeApps_latest or kdeApps_stable
Date: Sat, 15 Apr 2017 14:00:22 +0000
Message-ID: <6899.c294295110@nixpkgs.nixlore.dev>
In-Reply-To: <6899@nixpkgs.nixlore.dev>
References: <6899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6899#issuecomment-294295110
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS Wiki is defunct and should not be used as a source of any information.

KDE applications are available individually by name. Installing all applications is not a supported configuration.

EDIT: If you *really* want to install all the KDE applications we have, add this list to `/etc/nixos/configuration.nix`:
```.nix
{
environment.systemPackages = [
  ark
  dolphin
  filelight
  gwenview
  kate
  kdenlive
  kcalc
  kcachegrind
  kcolorchooser
  kcontacts
  kdf
  kgpg
  khelpcenter
  kig
  kmix
  kompare
  konsole
  krfb
  kwalletmanager
  marble
  okteta
  okular
  print-manager
  spectacle
];
}
```
