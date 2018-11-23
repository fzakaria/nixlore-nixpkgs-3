From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpscan: init at 3.4.0
Date: Fri, 23 Nov 2018 20:49:43 +0000
Message-ID: <50958.rc236017138@nixpkgs.nixlore.dev>
In-Reply-To: <50958.patch.b2ad334aebae@nixpkgs.nixlore.dev>
References: <50958@nixpkgs.nixlore.dev> <50958.patch.b2ad334aebae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50958#discussion_r236017138
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wpscan/default.nix b/pkgs/tools/security/wpscan/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +
> +bundlerApp {
> +  pname = "wpscan";
> +  gemdir = ./.;
> +  exes = [ "wpscan" ];
> +
> +  meta = with lib; {
> +    description = "black box WordPress vulnerability scanner";

```suggestion
    description = "Black box WordPress vulnerability scanner";
```
(nitpick)
