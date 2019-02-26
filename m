From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackertyper: init at 1.1
Date: Tue, 26 Feb 2019 13:05:59 +0000
Message-ID: <56401.rc260275066@nixpkgs.nixlore.dev>
In-Reply-To: <56401.rc260183100@nixpkgs.nixlore.dev>
References: <56401@nixpkgs.nixlore.dev> <56401.rc260183100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56401#discussion_r260275066
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2782,6 +2782,11 @@
>      github = "2chilled";
>      name = "Matthias Herrmann";
>    };
> +  marius851000 = {

I think that what you want to do is to squash your two commits into one commit. Then amend that commit to not include your addition to `maintainer-list.nix`. And then you can make a new commit with the change to the `maintainer-list.nix`.

And if you then wish you can re-order the commits so the `maintainer-list.nix` comes before the creation of the derivation file.
