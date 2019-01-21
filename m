From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package multiple python modules
Date: Mon, 21 Jan 2019 12:57:09 +0000
Message-ID: <54413.rc249440293@nixpkgs.nixlore.dev>
In-Reply-To: <54413.patch.90f4df8a4da8@nixpkgs.nixlore.dev>
References: <54413@nixpkgs.nixlore.dev> <54413.patch.90f4df8a4da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54413#discussion_r249440293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1943,6 +1943,15 @@
> [...]
> +  ivegotasthma = {
> +    email = "ivegotasthma@protonmail.com";
> +    github = "ivegotasthma";
> +    name = "John Doe";
> +    keys = [{
> +      longkeyid = "rsa4096/09AC52AEA87817A4";
> +      fingerprint = "4008 2A5B 56A4 79B9 83CB  95FD 09AC 52AE A878 17A4";
> +    }];

Where is this format for `maintainer-list.nix` documented?
