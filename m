From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] case-kak: init at unrelease-2020-04-06
Date: Sun, 16 Aug 2020 10:40:30 +0000
Message-ID: <84526.rc471096423@nixpkgs.nixlore.dev>
In-Reply-To: <84526.patch.05b246c024c2@nixpkgs.nixlore.dev>
References: <84526@nixpkgs.nixlore.dev> <84526.patch.05b246c024c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84526#discussion_r471096423
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/case.kak.nix b/pkgs/applications/editors/kakoune/plugins/case.kak.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchgit }:
> +stdenv.mkDerivation {

```suggestion

stdenv.mkDerivation {
```
