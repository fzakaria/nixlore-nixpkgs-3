From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Protonvpn ng update 2.2.0 to 2.2.2
Date: Wed, 25 Mar 2020 00:26:40 +0000
Message-ID: <81735.rc397541444@nixpkgs.nixlore.dev>
In-Reply-To: <81735.rc397537938@nixpkgs.nixlore.dev>
References: <81735@nixpkgs.nixlore.dev> <81735.rc397537938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81735#discussion_r397541444
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli-ng/default.nix b/pkgs/applications/networking/protonvpn-cli-ng/default.nix
> @@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
>    meta = with stdenv.lib; {

great catch!
