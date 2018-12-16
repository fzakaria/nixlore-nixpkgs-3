From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps2client: init at 2018-10-18
Date: Sun, 16 Dec 2018 20:25:19 +0000
Message-ID: <52396.rc241994498@nixpkgs.nixlore.dev>
In-Reply-To: <52396.rc241992049@nixpkgs.nixlore.dev>
References: <52396@nixpkgs.nixlore.dev> <52396.rc241992049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52396#discussion_r241994498
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ps2client/default.nix b/pkgs/applications/networking/ps2client/default.nix
> @@ -0,0 +1,25 @@
> +{ fetchFromGitHub, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  version = "unstable-2018-10-18";

i don't think so. I wrote with the right version shema and i don't like unstable- prefix but other time people complains about i didn't put it ( see #51423 for example). same concerning compiler search include path, we don't matter about that.
