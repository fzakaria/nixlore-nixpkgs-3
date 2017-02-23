From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Thu, 23 Feb 2017 09:17:02 +0000
Message-ID: <23080.rc102668688@nixpkgs.nixlore.dev>
In-Reply-To: <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev> <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#discussion_r102668688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  # Has no tests
> +  doCheck = false;
> +
> +  src = fetchgit {
> +    url = "git://github.com/linode/cli";
> +    rev = "8d475f3ff161b64dbe1aff167897974f92475a3c";
> +    sha256 = "1c24c7n3fq9c3yibw1i4zlk3hdcjaqcd5cq4kvvw4hfg2l3w6a21";

Please use `fetchFromGitHub` here instead of `fetchgit`
