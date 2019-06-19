From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpbfimageplugin: init at 1.4
Date: Wed, 19 Jun 2019 23:07:59 +0000
Message-ID: <63506.rc295558896@nixpkgs.nixlore.dev>
In-Reply-To: <63506.patch.d3a534863fbd@nixpkgs.nixlore.dev>
References: <63506@nixpkgs.nixlore.dev> <63506.patch.d3a534863fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63506#discussion_r295558896
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4671,6 +4671,11 @@
>      github = "sigma";
>      name = "Yann Hodique";
>    };
> +  sikmir = {
> +    email = "sikmir@gmail.com";
> +    github = "sikmir";
> +    name = "Nikolay Korotkiy";
> +  };

IIRC, adding yourself as a maintainer is preferred to be a separate commit.

Something like, `maintainers: add sikmir`. Then apply the qtpbfimageplugin commit.

Other than that, `nix-review pr 63506` passed, and LGTM otherwise
