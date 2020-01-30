From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Thu, 30 Jan 2020 19:05:25 +0000
Message-ID: <75210.rc373136561@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc372916597@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc372916597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r373136561
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [ pkg-config python3 cmake ninja ];
> +
> +  buildInputs = [
> +    qtbase qtimageformats ffmpeg openalSoft lzma lz4 xxHash
> +    zlib minizip openssl enchant libtgvoip range-v3
> +  ];
> +
> +  enableParallelBuilding = true;

fixed
