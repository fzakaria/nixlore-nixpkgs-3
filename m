From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Mon, 28 Oct 2019 16:04:02 +0000
Message-ID: <72020.rc339651262@nixpkgs.nixlore.dev>
In-Reply-To: <72020.rc339311767@nixpkgs.nixlore.dev>
References: <72020@nixpkgs.nixlore.dev> <72020.rc339311767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72020#discussion_r339651262
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ps_mem/default.nix b/pkgs/tools/system/ps_mem/default.nix
> @@ -1,16 +1,16 @@
> [...]
>    name = "${pname}-${version}";
>  
>    src = fetchFromGitHub {
>      owner = "pixelb";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0kcxlmfisbwf24p2k72njfyfp22fjr9p9zalg9b4w0yhnlzk24ph";
> +    rev = "9f54e1aa3a87ec176ce8b71f02673e0d8293b344";

@jonringer ps_mem author tagged release. I've added update commit
