From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Mon, 14 Oct 2019 00:18:15 +0000
Message-ID: <71095.rc334305759@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.66081ceb163b@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.66081ceb163b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334305759
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kwalletcli/default.nix b/pkgs/tools/security/kwalletcli/default.nix
> @@ -1,5 +1,5 @@
>  { mkDerivation, fetchFromGitHub, lib, makeWrapper, pkgconfig
> -, kcoreaddons, ki18n, kwallet, mksh, pinentry_qt5 }:
> +, kcoreaddons, ki18n, kwallet, mksh, pinentry-qt5 }:

```suggestion
, kcoreaddons, ki18n, kwallet, mksh, pinentry-qt }:
```
