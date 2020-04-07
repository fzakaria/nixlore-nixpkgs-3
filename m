From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shfmt: 3.0.2 -> 3.1.0
Date: Tue, 07 Apr 2020 12:59:55 +0000
Message-ID: <84594.rc404788601@nixpkgs.nixlore.dev>
In-Reply-To: <84594.rc404773375@nixpkgs.nixlore.dev>
References: <84594@nixpkgs.nixlore.dev> <84594.rc404773375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84594#discussion_r404788601
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/shfmt/default.nix b/pkgs/tools/text/shfmt/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "1q0gazh87y7sl5sl5m046a83d64aas9xnbg2d1d1h2vwcqdaccp2";
> +    sha256 = "1k0bq4b4rv6wrh24jvcnpg1mfqrzqhl90zg4zibxzv3zkhjdskzh";
>    };
>  
> -  modSha256 = "1ll2cxhgf8hh19wzdykgc81c4yfcp8bzmfaif08nvvb63rhjdb5y";
> +  modSha256 = "080k8d5rp8kyg0x7vjxm758b9ya9z336yd4rcqws7yhqawxiv55z";
>    subPackages = ["cmd/shfmt"];

Upstream seems to have broken this, it wasn't needed previously and even the 3.1.0 pre-built binaries don't set the version correctly.
