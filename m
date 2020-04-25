From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-anything: fix building with linux kernel 5.6
Date: Sat, 25 Apr 2020 15:51:12 +0000
Message-ID: <85883.rc415088754@nixpkgs.nixlore.dev>
In-Reply-To: <85883.patch.65527129079f@nixpkgs.nixlore.dev>
References: <85883@nixpkgs.nixlore.dev> <85883.patch.65527129079f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85883#discussion_r415088754
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-anything/default.nix b/pkgs/desktops/deepin/deepin-anything/default.nix
> @@ -12,6 +12,13 @@ mkDerivation rec {
>      sha256 = "1kvyffrii4b012f6ld1ih14qrn7gg5cxbdpbkac0wxb22hnz0azm";
>    };
>  
> +  patches = [

a comment for what the patch does?
