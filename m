From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onionshare: init at 2.2
Date: Wed, 22 Apr 2020 17:30:51 +0000
Message-ID: <85765.rc413177946@nixpkgs.nixlore.dev>
In-Reply-To: <85765.patch.ffb41f8cf9ca@nixpkgs.nixlore.dev>
References: <85765@nixpkgs.nixlore.dev> <85765.patch.ffb41f8cf9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85765#discussion_r413177946
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4407,6 +4407,15 @@
> [...]
> +  lourkeur = {
> +    name = "Louis Bettens";
> +    email = "louis@bettens.info";
> +    github = "lourkeur";
> +    githubId = 15657735;
> +    keys = [{
> +      longkeyid = "ed25519/0xDFE1D4A017337E2A";
> +      fingerprint = "5B93 9CFA E8FC 4D8F E07A  3AEA DFE1 D4A0 1733 7E2A";

```suggestion
      fingerprint = "5B93 9CFA E8FC 4D8F E07A  3AEA DFE1 D4A0 1733 7E2A";
    }];
```

This (should) fix ofborg :)
