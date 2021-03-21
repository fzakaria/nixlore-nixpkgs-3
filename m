From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mutt-ics: Init at 2020-02-26
Date: Sun, 21 Mar 2021 02:44:26 +0000
Message-ID: <81111.rc598210740@nixpkgs.nixlore.dev>
In-Reply-To: <81111.patch.49427b5ebeee@nixpkgs.nixlore.dev>
References: <81111@nixpkgs.nixlore.dev> <81111.patch.49427b5ebeee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81111#discussion_r598210740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt-ics/default.nix b/pkgs/applications/networking/mailreaders/mutt-ics/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, python3Packages, fetchFromGitHub }:

```suggestion
{ lib, stdenv, python3Packages, fetchFromGitHub }:
```
