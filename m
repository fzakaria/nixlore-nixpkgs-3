From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Fri, 15 Jun 2018 16:34:56 +0000
Message-ID: <41782.rc195798397@nixpkgs.nixlore.dev>
In-Reply-To: <41782.rc195743339@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev> <41782.rc195743339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#discussion_r195798397
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix b/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  # modDirVersion needs to be x.y.z.
> +  modDirVersion = "4.14.47";
> +
> +  # branchVersion needs to be x.y. 
> +  extraMeta.branch = "4.14";
> +
> +  src = fetchurl {

Ugh, is nothing sacred!! I assumed GitHub's tarballs at least would be deterministic.

Will fix. Thanks for looking!
