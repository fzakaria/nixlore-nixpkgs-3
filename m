From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: move FDK codec to optional choice
Date: Wed, 11 Apr 2018 21:08:17 +0000
Message-ID: <38809.rc180898791@nixpkgs.nixlore.dev>
In-Reply-To: <38809.rc180894523@nixpkgs.nixlore.dev>
References: <38809@nixpkgs.nixlore.dev> <38809.rc180894523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38809#discussion_r180898791
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -75,7 +75,6 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--disable-df-fetch"
>      "--disable-df-verify"
> -    "--enable-fdk-aac"

I didn't knew there is such possibility.
Ok. I would redo it now.
