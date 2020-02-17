From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Mon, 17 Feb 2020 03:42:51 +0000
Message-ID: <70754.rc379974350@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.8f9b4c1318f3@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.8f9b4c1318f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r379974350
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3837,6 +3837,11 @@
>      githubId = 15692230;
>      name = "Muhammad Herdiansyah";
>    };
> +  konstantsky = {
> +    email = "konstantin@konstantsky.pw";
> +    github = "konstantinous";
> +    name = "Konstantin Khokhlov";
> +  };

should be a separate commit:
```
maintainers: add konstantsky
```
also add githubId
