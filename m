From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chase: init at 0.5.2
Date: Mon, 02 Jan 2017 19:01:21 +0000
Message-ID: <21590.rc94339897@nixpkgs.nixlore.dev>
In-Reply-To: <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
References: <21590@nixpkgs.nixlore.dev> <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21590#discussion_r94339897
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/chase/default.nix b/pkgs/tools/system/chase/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = {
> +    description = "Follow a symlink and print out its target file";
> +    longDescription = ''
> +      A commandline program that chases symbolic filesystems links to the original file
> +    '';
> +    homepage = "https://qa.debian.org/developer.php?login=rotty%40debian.org";
> +    license = stdenv.lib.licenses.gpl2Plus;
> +    maintainers = [ "Maurizio Di Pietro" ];

Please add a proper entry to `maintainers`.
