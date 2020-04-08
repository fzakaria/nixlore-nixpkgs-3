From: "tasmo" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop crashes when attempting to attach a file on KDE system
Date: Wed, 08 Apr 2020 21:29:23 +0000
Message-ID: <83544.c611204734@nixpkgs.nixlore.dev>
In-Reply-To: <83544@nixpkgs.nixlore.dev>
References: <83544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83544#issuecomment-611204734
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Yes, I'm on master with the latest commits. The `riot-desktop.nix` shows at the top:

```nix
  { stdenv, fetchFromGitHub
  , makeWrapper, makeDesktopItem, mkYarnPackage
  , electron_7, riot-web, gtk3
  , wrapGAppsHook, glib
  }:
```
