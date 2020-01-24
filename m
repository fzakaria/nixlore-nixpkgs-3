From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Fri, 24 Jan 2020 22:00:12 +0000
Message-ID: <75210.rc370861559@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc370839127@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc370839127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r370861559
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtgvoip/default.nix b/pkgs/development/libraries/libtgvoip/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +  buildInputs = [ openssl libopus alsaLib libpulseaudio ];
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "VoIP library for Telegram clients";
> +    longDescription = ''
> +      VoIP library for Telegram clients

fixed
