From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-repellent: unstable-2018-12-29 -> 0.1.5
Date: Sun, 19 Jan 2020 14:14:06 +0000
Message-ID: <77965.rc368297275@nixpkgs.nixlore.dev>
In-Reply-To: <77965.patch.0977ca4c2d95@nixpkgs.nixlore.dev>
References: <77965@nixpkgs.nixlore.dev> <77965.patch.0977ca4c2d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77965#discussion_r368297275
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noise-repellent/default.nix b/pkgs/applications/audio/noise-repellent/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.1.5";
>  
>    src = fetchFromGitHub {
>      owner = "lucianodato";
>      repo = pname;
> -    rev = "9efdd0b41ec184a792087c87cbf5382f455e33ec";
> -    sha256 = "0pn9cxapfvb5l62q86bchyfll1290vi0rhrzarb1jpc4ix7kz53c";
> +    rev = "v${version}";

```suggestion
    rev = version;
```
