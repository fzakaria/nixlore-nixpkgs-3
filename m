From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fira fonts: Update url
Date: Sun, 10 Jun 2018 18:53:34 +0000
Message-ID: <41805.rc194266657@nixpkgs.nixlore.dev>
In-Reply-To: <41805.rc194266168@nixpkgs.nixlore.dev>
References: <41805@nixpkgs.nixlore.dev> <41805.rc194266168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41805#discussion_r194266657
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-mono/default.nix b/pkgs/data/fonts/fira-mono/default.nix
> @@ -3,17 +3,17 @@
>  fetchzip {
>    name = "fira-mono-3.206";
>  
> -  url = http://www.carrois.com/downloads/fira_mono_3_2/FiraMonoFonts3206.zip;
> +  url = https://github.com/mozilla/Fira/archive/4.106.zip;

fira and fira-mono are released together, but with different versions https://github.com/mozilla/Fira/releases/tag/4.106
