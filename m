From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcm2niix: init at 1.0.20170130
Date: Mon, 15 Jan 2018 06:40:58 +0000
Message-ID: <33883.rc161439013@nixpkgs.nixlore.dev>
In-Reply-To: <33883.rc161436056@nixpkgs.nixlore.dev>
References: <33883@nixpkgs.nixlore.dev> <33883.rc161436056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33883#discussion_r161439013
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    longDescription = ''
> +      dcm2niix is a designed to convert neuroimaging data from the
> +      DICOM format to the NIfTI format.
> +    '';
> +    homepage = https://www.nitrc.org/projects/dcm2nii;
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = [ stdenv.lib.maintainers.ashgillman ];
> +    platforms = stdenv.lib.platforms.linux;

Thanks for your feedback. Should this be the case given that I haven't tested against darwin?
