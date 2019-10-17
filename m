From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managesieve: init at 0.6
Date: Thu, 17 Oct 2019 00:30:03 +0000
Message-ID: <71028.rc335766118@nixpkgs.nixlore.dev>
In-Reply-To: <71028.patch.2b64a4c44c00@nixpkgs.nixlore.dev>
References: <71028@nixpkgs.nixlore.dev> <71028.patch.2b64a4c44c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71028#discussion_r335766118
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1415,6 +1415,16 @@
> [...]
> +    email = "dadada@dadada.li";
> +    github = "dadada";
> +    githubId = 7216772;
> +    keys = [{
> +      longkeyid = "ed25519/0xEEB8D1CE62C4DFEA";
> +      fingerprint = "D68C 8469 5C08 7E0F 733A  28D0 EEB8 D1CE 62C4 DFEA";
> +    }];
> +  };

this should be a separate commit:
```
maintainers: add dadada
```
