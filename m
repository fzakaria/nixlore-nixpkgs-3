From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Tue, 01 Oct 2019 13:53:28 +0000
Message-ID: <70055.rc330069842@nixpkgs.nixlore.dev>
In-Reply-To: <70055.rc329723768@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.rc329723768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r330069842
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

Please force-push to remove the previous commit and the revert. The PR should only contain two commits:
- maintainers: add shahrukh330
- pythonPacakges.qds_sdk: init at 1.12.0

Thank you!
