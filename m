From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 14:59:47 +0000
Message-ID: <67357.rc317364059@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317362330@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317362330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317364059
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  LD_LIBRARY_PATH = "${ocl-icd}/lib";
> +
> +  meta = with stdenv.lib; {
> +    description = "Software defined radio (SDR) software";
> +    longDescription = ''
> +        SDRangel is an Open Source Qt5 / OpenGL 3.0+ SDR and signal analyzer frontend to various hardware.
> +    '';
> +    homepage = https://github.com/f4exb/sdrangel;

I just copied, i haven't seen a single package that does that, looked weird to me but i just did like the others ^
