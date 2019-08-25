From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sun, 25 Aug 2019 11:17:57 +0000
Message-ID: <67357.rc317393357@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317391195@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317391195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317393357
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0zbx0gklylk8npb3wnnmqpam0pdxl40f20i3wzwwh4gqrppxywzx";
> +    fetchSubmodules = false;
> +  };
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [
> +    glew opencv3 libusb boost libopus limesuite libav libiio libpulseaudio
> +    qtbase qtwebsockets qtmultimedia wrapQtAppsHook

yeah i just realised i left it here, removed it just now, i started writting that derivation before knowing about the qt thingy ^
