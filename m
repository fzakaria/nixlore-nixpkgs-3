From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotools: 2019-06-03 -> 2019-07-06
Date: Sun, 07 Jul 2019 16:38:39 +0000
Message-ID: <64335.rc300875442@nixpkgs.nixlore.dev>
In-Reply-To: <64335.rc300747676@nixpkgs.nixlore.dev>
References: <64335@nixpkgs.nixlore.dev> <64335.rc300747676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64335#discussion_r300875442
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
> @@ -2,16 +2,20 @@
> [...]
>      inherit rev;
>      url = "https://go.googlesource.com/tools";
> -    sha256 = "0sa41fi38b6pvz7jjr6vqrd152qjvmbcagm1qdxw41vqcdw3ljx3";
> +    sha256 = "07k0bgl5w2106ahvyd3lvfd3j02b40h73vmhqnb5mbj3xa8sibyb";
>    };
>  
> -  modSha256 = "0cm7fwb1k5hvbhh86kagzsw5vwgkr6dr7glhbjxg5xaahlhx2w5w";
> +  postPatch = ''

Done
