From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epsxe: init at 2.0.5
Date: Tue, 26 Sep 2017 16:54:52 +0000
Message-ID: <29810.rc141117416@nixpkgs.nixlore.dev>
In-Reply-To: <29810.rc141117180@nixpkgs.nixlore.dev>
References: <29810@nixpkgs.nixlore.dev> <29810.rc141117180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29810#discussion_r141117416
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/epsxe/default.nix b/pkgs/misc/emulators/epsxe/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
> +      --set-rpath ${stdenv.lib.makeLibraryPath buildInputs} \
> +      $out/bin/epsxe
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://epsxe.com/;
> +    license = licenses.unfree;

Definitely. In a few minutes.
