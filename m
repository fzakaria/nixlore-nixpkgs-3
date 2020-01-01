From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added micronucleus
Date: Wed, 01 Jan 2020 17:53:37 +0000
Message-ID: <76621.rc362335311@nixpkgs.nixlore.dev>
In-Reply-To: <76621.patch.b8ccc3385de3@nixpkgs.nixlore.dev>
References: <76621@nixpkgs.nixlore.dev> <76621.patch.b8ccc3385de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76621#discussion_r362335311
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1075,6 +1075,23 @@
> [...]
>      name = "Jos van Bakel";
>    };
> +  cab404 = {
> +    email = "cab404@mailbox.org";
> +    github = "cab404";
> +    githubId = 6453661;
> +    name = "Vladimir Serov";
> +    keys = [

please compact this a bit, like done in the other examples in this file.
