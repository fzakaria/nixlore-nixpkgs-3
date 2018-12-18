From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radarr: 0.2.0.1120 -> 0.2.0.1217
Date: Tue, 18 Dec 2018 14:21:39 +0000
Message-ID: <52037.rc242554552@nixpkgs.nixlore.dev>
In-Reply-To: <52037.patch.901f1299a6b4@nixpkgs.nixlore.dev>
References: <52037@nixpkgs.nixlore.dev> <52037.patch.901f1299a6b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52037#discussion_r242554552
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radarr/default.nix b/pkgs/servers/radarr/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    src = fetchurl {
> -    url = "https://github.com/Radarr/Radarr/releases/download/v${version}/Radarr.develop.${version}.linux.tar.gz";
> -    sha256 = "0vsjaza0k4djb3vnazl2py4qmbxqfyyr0x9p4flq78yn79hp3439";
> +    url = "https://github.com/Radarr/Radarr/releases/download/v${version}/Radarr.v${version}.linux.tar.gz";
> +    sha256 = "09zzvfqpv58b79a906013pjq42qwbibf16rz24gnqg7wq7az83jy";
>    };
>  
>    buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
