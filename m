From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodelife: init at 0.8.3.93
Date: Tue, 20 Aug 2019 16:16:32 +0000
Message-ID: <67067.rc315781646@nixpkgs.nixlore.dev>
In-Reply-To: <67067.rc315767422@nixpkgs.nixlore.dev>
References: <67067@nixpkgs.nixlore.dev> <67067.rc315767422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67067#discussion_r315781646
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kodelife/default.nix b/pkgs/applications/graphics/kodelife/default.nix
> @@ -0,0 +1,53 @@
> +{ stdenv
> +, fetchzip
> +, alsaLib
> +, glib
> +, gst_all_1
> +, libGLU_combined
> +, xlibs

Fixed in 8492dfeaba2569f3eba6e910ecd970d7ed45e028
