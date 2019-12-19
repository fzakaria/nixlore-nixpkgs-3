From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobuster: init at 3.0.1
Date: Thu, 19 Dec 2019 17:52:58 +0000
Message-ID: <75902.rc359990099@nixpkgs.nixlore.dev>
In-Reply-To: <75902.rc359984953@nixpkgs.nixlore.dev>
References: <75902@nixpkgs.nixlore.dev> <75902.rc359984953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75902#discussion_r359990099
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gobuster/default.nix b/pkgs/tools/security/gobuster/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "0q8ighqykh8qyvidnm6az6dc9mp32bbmhkmkqzl1ybbw6paa8pym";
> +  };
> +
> +  modSha256 = "0jq0z5s05vqdvq7v1gdjwlqqwbl1j2rv9f16k52idl50vdiqviql";
> +
> +  meta = with lib; {
> +    description = "Tool used to brute-force URIs, DNS subdomains, Virtual Host names on target web servers";
> +    homepage = "https://github.com/Or/gobuster";

Good catch!
I sometimes fail to use my editor properly...
