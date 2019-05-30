From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: init at 10.5.1
Date: Thu, 30 May 2019 11:47:09 +0000
Message-ID: <53013.rc288958945@nixpkgs.nixlore.dev>
In-Reply-To: <53013.patch.fd121cdd8806@nixpkgs.nixlore.dev>
References: <53013@nixpkgs.nixlore.dev> <53013.patch.fd121cdd8806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53013#discussion_r288958945
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/betaflight-configurator/default.nix b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
> @@ -0,0 +1,53 @@
> +{stdenv, fetchurl, unzip, runtimeShell, makeDesktopItem, nwjs }:

```suggestion
{stdenv, fetchurl, unzip, runtimeShell, makeDesktopItem, nwjs, wrapGAppsHook, gsettings-desktop-schemas, gtk3 }:
```
