From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Fri, 24 Feb 2017 18:04:40 +0000
Message-ID: <23080.rc102997072@nixpkgs.nixlore.dev>
In-Reply-To: <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev> <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#discussion_r102997072
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linode";
> +    repo = "cli";
> +    rev = "v${version}";
> +    sha256 = "1wiz067wgxi4z4rz4n9p7dlvx5z4hkl2nxpfvhikl6dri4m2nkkp";
> +  };
> +
> +  # src = fetchgit {

Please remove this
