From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: init at release-2019-10-13
Date: Fri, 18 Oct 2019 12:04:09 +0000
Message-ID: <71324.rc336456514@nixpkgs.nixlore.dev>
In-Reply-To: <71324.patch.88c80893baba@nixpkgs.nixlore.dev>
References: <71324@nixpkgs.nixlore.dev> <71324.patch.88c80893baba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71324#discussion_r336456514
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/boulder/default.nix b/pkgs/tools/admin/boulder/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "boulder";
> +    rev = version;
> +    sha256 = "0kis23dnjja6jp192rjpv2m9m2zmzfwhs93440nxg354k6fp8jdg";
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/letsencrypt/boulder";
> +    description = "An ACME-based CA, written in Go.";

(nitpick²)
```suggestion
    description = "An ACME-based CA, written in Go";
```
As per [manual guidelines](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes)
