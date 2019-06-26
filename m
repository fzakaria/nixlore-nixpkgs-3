From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mptcp tools
Date: Wed, 26 Jun 2019 11:44:21 +0000
Message-ID: <62981.rc297620863@nixpkgs.nixlore.dev>
In-Reply-To: <62981.patch.e775f2ddd2f2@nixpkgs.nixlore.dev>
References: <62981@nixpkgs.nixlore.dev> <62981.patch.e775f2ddd2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62981#discussion_r297620863
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iproute/mptcp.nix b/pkgs/os-specific/linux/iproute/mptcp.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "iproute_mptcp";
> +  version = "0.95";
> +
> +  src = fetchFromGitHub {
> +    owner = "multipath-tcp";
> +    repo = "iproute-mptcp";
> +    rev = "mptcp_v${version}";
> +    sha256 = "070891hfi9z5y4v28gwnyy934ynnanmbi4mh4cx4zhq2azbhbnzc";

here ;-), should be 07fihvwlaj0ng8s8sxqhd0a9h1narcnp4ibk88km9cpsd32xv4q3
