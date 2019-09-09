From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: init at 0.2.1
Date: Mon, 09 Sep 2019 15:41:09 +0000
Message-ID: <64310.rc322314425@nixpkgs.nixlore.dev>
In-Reply-To: <64310.patch.eb824c144e81@nixpkgs.nixlore.dev>
References: <64310@nixpkgs.nixlore.dev> <64310.patch.eb824c144e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64310#discussion_r322314425
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-ansi.nix b/pkgs/applications/editors/kakoune/plugins/kak-ansi.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "kak-ansi";
> +  version = "0.2.1";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```
