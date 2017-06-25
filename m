From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: add openblas support
Date: Sun, 25 Jun 2017 09:35:09 +0000
Message-ID: <26733.rc123894500@nixpkgs.nixlore.dev>
In-Reply-To: <26733.patch.0eb34ac75460@nixpkgs.nixlore.dev>
References: <26733@nixpkgs.nixlore.dev> <26733.patch.0eb34ac75460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26733#discussion_r123894500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
> @@ -15,6 +15,7 @@
>  , enableFfmpeg    ? false, ffmpeg
>  , enableGStreamer ? false, gst_all_1
>  , enableEigen     ? false, eigen
> +, enableOpenblas  ? false, openblas

@viric @mdaiter what criterion did you choose to decide which features to enable in opencv?
