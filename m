From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charliecloud: init at 0.9.8
Date: Wed, 03 Apr 2019 16:32:50 +0000
Message-ID: <58936.rc271829534@nixpkgs.nixlore.dev>
In-Reply-To: <58936.patch.8a298f8d5a10@nixpkgs.nixlore.dev>
References: <58936@nixpkgs.nixlore.dev> <58936.patch.8a298f8d5a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58936#discussion_r271829534
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "PREFIX=$(out)"
> +    "LIBEXEC_DIR=lib/charliecloud"
> +  ];
> +
> +  meta = {                                                                                   
> +    description = "User-defined software stacks (UDSS) for high-performance computing (HPC) centers";
> +    longDescription = ''
> +      Charliecloud uses Linux user namespaces to run containers with no privileged operations or daemons and minimal configuration changes on center resources. This simple approach avoids most security risks while maintaining access to the performance and functionality already on offer.'';

Please insert some line breaks here.
