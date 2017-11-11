From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: init at git-2017-11-02
Date: Sat, 11 Nov 2017 22:54:30 +0000
Message-ID: <31184.rc150395508@nixpkgs.nixlore.dev>
In-Reply-To: <31184.rc149976675@nixpkgs.nixlore.dev>
References: <31184@nixpkgs.nixlore.dev> <31184.rc149976675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31184#discussion_r150395508
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/openmsx/default.nix b/pkgs/misc/emulators/openmsx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "A MSX emulator";
> +    longDescription = ''
> +      OpenMSX is an emulator for the MSX home computer system. Its goal is
> +      to emulate all aspects of the MSX with 100% accuracy.
> +    '';
> +    homepage = http://openmsx.org;

Done!
