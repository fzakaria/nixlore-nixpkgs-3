From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak-cpu: init at 1.3.0
Date: Wed, 18 Oct 2017 00:23:45 +0000
Message-ID: <30511.rc145290705@nixpkgs.nixlore.dev>
In-Reply-To: <30511.patch.1988e39fa117@nixpkgs.nixlore.dev>
References: <30511@nixpkgs.nixlore.dev> <30511.patch.1988e39fa117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30511#discussion_r145290705
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/xmr-stak-cpu.nix b/pkgs/applications/altcoins/xmr-stak-cpu.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "1i12zdzkvmnmx2r40hp71vr019ws7s1gkabwj4my27z6hinw6f8b";
> +  };
> +
> +  meta = {
> +    description = "Universal Stratum pool miner (CPU version)";
> +    homepage = https://github.com/fireice-uk/xmr-stak-cpu;
> +    maintainers = [stdenv.lib.maintainers.nico202];
> +    inherit version;

This line is not needed.
