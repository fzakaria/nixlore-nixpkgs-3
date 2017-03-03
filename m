From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttylog: 0.26 -> 0.29
Date: Fri, 03 Mar 2017 01:12:59 +0000
Message-ID: <23417.rc104070097@nixpkgs.nixlore.dev>
In-Reply-To: <23417.patch.07256a6d441f@nixpkgs.nixlore.dev>
References: <23417@nixpkgs.nixlore.dev> <23417.patch.07256a6d441f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23417#discussion_r104070097
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttylog/default.nix b/pkgs/tools/misc/ttylog/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.29";
>  
>    src = fetchFromGitHub {
>      owner = "rocasa";
>      repo = "ttylog";
> -    rev = version;
> -    sha256 = "1xvqch1dwpl2d89n9cjcxhqbpvm50fspj5yn883wbii6dpg62p84";
> +    rev = "${version}";

Why this change?
