From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.52.1 -> 7.53.0
Date: Wed, 22 Feb 2017 02:15:43 +0000
Message-ID: <23063.rc102369659@nixpkgs.nixlore.dev>
In-Reply-To: <23063.rc102358372@nixpkgs.nixlore.dev>
References: <23063@nixpkgs.nixlore.dev> <23063.rc102358372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23063#discussion_r102369659
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -21,14 +21,14 @@ assert scpSupport -> libssh2 != null;
> [...]
>  
>    src = fetchurl {
>      url = "http://curl.haxx.se/download/${name}.tar.bz2";
> -    sha256 = "16rqhyzlpnivifin8n7l2fr9ihay9v2nw2drsniinb6bcykqaqfi";
> +    sha256 = "008833dd9w4l2277q9r0bsq1vqmm0fr7qqyzvqlw5d47xy5mld5j";
>    };
>  
> -  patches = [ ./issue-1174.patch ];

we tend to pop patches in and out as CVEs come up, just makes it easier...
