From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Tue, 20 Nov 2018 18:16:06 +0000
Message-ID: <50747.rc235114879@nixpkgs.nixlore.dev>
In-Reply-To: <50747.rc235107753@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.rc235107753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r235114879
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/traverso/default.nix b/pkgs/applications/audio/traverso/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  name = "traverso-${version}";
> +  version = "0.49.5";
> +
> +  src = fetchgit {
> +    url = "https://git.savannah.gnu.org/git/traverso.git";
> +    rev = "2e215feaa9aebe104658c14d1820abdece7fb287";

haha aye it is. Mostly adding for some software archeology.

I'll switch it to fetchurl . That has the 49.5 set in CMakeLists.
