From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Tue, 18 Feb 2020 01:22:43 +0000
Message-ID: <71166.rc380415282@nixpkgs.nixlore.dev>
In-Reply-To: <71166.patch.07b72e9e2ee2@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.patch.07b72e9e2ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r380415282
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6432,6 +6432,12 @@
> [...]
>      name = "Sam Stites";
>    };
> +  strager = {
> +    email = "strager.nds@gmail.com";
> +    github = "strager";
> +    githubId = 48666;
> +    name = "strager";
> +  };

please add as separate commit
```
maintainers: add strager
```
