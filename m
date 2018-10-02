From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-gandi: init at 0.0.1
Date: Tue, 02 Oct 2018 03:40:26 +0000
Message-ID: <47246.rc221818339@nixpkgs.nixlore.dev>
In-Reply-To: <47246.patch.ab5faf440405@nixpkgs.nixlore.dev>
References: <47246@nixpkgs.nixlore.dev> <47246.patch.ab5faf440405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47246#discussion_r221818339
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-provider-gandi/default.nix b/pkgs/applications/networking/cluster/terraform-provider-gandi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Terraform provider for the Gandi LiveDNS service.";
> +    homepage = "https://github.com/tiramiseb/terraform-provider-gandi";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ manveru ];
> +  };
> +}

please move this entire package to `pkgs/applications/networking/cluster/terraform-providers/gandi`. (make sure to rebase over current master).
