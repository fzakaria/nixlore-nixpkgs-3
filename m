From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opuslib: init at 3.0.3
Date: Mon, 23 Mar 2020 16:37:09 +0000
Message-ID: <83221.rc396590711@nixpkgs.nixlore.dev>
In-Reply-To: <83221.patch.0711fd4d0592@nixpkgs.nixlore.dev>
References: <83221@nixpkgs.nixlore.dev> <83221.patch.0711fd4d0592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83221#discussion_r396590711
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7318,6 +7318,12 @@
> [...]
>      name = "Stefan Rohrbacher";
>    };
> +  "thelegy" = {
> +    email = "mail+nixos@0jb.de";
> +    github = "thelegy";
> +    githubId = "3105057";
> +    name = "Jan Beinke";
> +  };

this should be a separate commit
```
maintainers: add thelegy
```
```suggestion
  "thelegy" = {
    email = "mail+nixos@0jb.de";
    github = "thelegy";
    githubId = 3105057;
    name = "Jan Beinke";
  };
```
