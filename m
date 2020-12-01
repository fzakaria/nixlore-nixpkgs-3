From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Tue, 01 Dec 2020 09:17:45 +0000
Message-ID: <87735.rc533200170@nixpkgs.nixlore.dev>
In-Reply-To: <87735.patch.a23830fb970f@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.patch.a23830fb970f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533200170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, gdk-pixbuf, glib, ibus, libnotify

```suggestion
{ stdenv, fetchFromGitHub, cmake, pkg-config, gdk-pixbuf, glib, ibus, libnotify
```
