From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] longview: unstable-2015-09-10 -> 1.1.5
Date: Sun, 18 Sep 2016 14:33:51 +0000
Message-ID: <18711.rc79307122@nixpkgs.nixlore.dev>
In-Reply-To: <18711.patch.5e867f00af55@nixpkgs.nixlore.dev>
References: <18711@nixpkgs.nixlore.dev> <18711.patch.5e867f00af55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18711#discussion_r79307122
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/longview/default.nix b/pkgs/servers/monitoring/longview/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    name = "longview-${version}";
>  
>    src = fetchFromGitHub {
>      owner = "linode";
>      repo = "longview";
> -    rev = "5bcc9b60896b72de2d14f046f911477c26eb70ba";
> -    sha256 = "1i6va44bx2zfgbld7znf1slph0iqidlahq2xh3kd8q4lhvbrjn02";
> +    rev = "240db8f231081270d6a478809dc73574b59a2918";

Note that tags are also valid revs, so `v${version}` should work here.
