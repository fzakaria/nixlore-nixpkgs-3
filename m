From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Sun, 08 Dec 2019 15:43:29 +0000
Message-ID: <75210.rc355195285@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc355190072@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc355190072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r355195285
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    sha256 = "1mzfvcgj42r05k27423hbkvgg0gjrm3xv9hvadfqaq1ys46bpqi0";
> +  };
> +
> +  patches = [
> +    ./tdesktop.patch
> +    "${archPatches}/no-gtk2.patch"
> +    ./Use-system-wide-font.patch
> +    animatedStickersPatch

Ah, okay.
