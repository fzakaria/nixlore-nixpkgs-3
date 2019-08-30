From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 0.1.0 -> 0.1.1
Date: Fri, 30 Aug 2019 05:04:53 +0000
Message-ID: <67711.rc319357330@nixpkgs.nixlore.dev>
In-Reply-To: <67711.patch.aaad52ba7af2@nixpkgs.nixlore.dev>
References: <67711@nixpkgs.nixlore.dev> <67711.patch.aaad52ba7af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67711#discussion_r319357330
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -4,13 +4,13 @@
> [...]
> +  version = "0.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "olive-editor";
>      repo = "olive";
>      rev = version;
> -    sha256 = "191nk4c35gys4iypykcidn6h27c3sbjfy117q7h9h1qilz2wm94z";
> +    sha256 = "0df1b596d48d8b9d9fa3f5d0055000ef3b1ac2f12ce18fdedeb54b3c0e882a89";

Wrong sha, please fix. See the grahamcofborg check results.
