From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobuster: init at 3.0.1
Date: Thu, 19 Dec 2019 06:17:52 +0000
Message-ID: <75902.rc359701475@nixpkgs.nixlore.dev>
In-Reply-To: <75902.patch.583b1a3b8960@nixpkgs.nixlore.dev>
References: <75902@nixpkgs.nixlore.dev> <75902.patch.583b1a3b8960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75902#discussion_r359701475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gobuster/default.nix b/pkgs/tools/security/gobuster/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0q8ighqykh8qyvidnm6az6dc9mp32bbmhkmkqzl1ybbw6paa8pym";
> +  };
> +
> +  modSha256 = "0jq0z5s05vqdvq7v1gdjwlqqwbl1j2rv9f16k52idl50vdiqviql";
> +
> +  meta = with lib; {
> +    description = "A tool used to brute-force: URIs (directories and files) in web sites, DNS subdomains (with wildcard support), Virtual Host names on target web servers";

the description should be more concise, ideally <80 characters
```suggestion
    description = "Tool used to brute-force URIs, DNS subdomains, and Virtual Host names on target web servers";
```
