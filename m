From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Mon, 30 Sep 2019 18:29:56 +0000
Message-ID: <70055.rc329723768@nixpkgs.nixlore.dev>
In-Reply-To: <70055.patch.e082fe47b7fe@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.patch.e082fe47b7fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r329723768
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5807,6 +5807,12 @@
> [...]
>      name = "Sebastian Graf";
>    };
> +  shahrukh330 = {
> +    email = "shahrukh330@gmail.com";
> +    github = "shahrukh330";
> +    githubId = 1588288;
> +    name = "Shahrukh Khan";
> +  };

@shahrukh330 please put this in a separate commit. Your PR should have one commit for the new maintainer, and another for the qds_sdk init (current commit).
