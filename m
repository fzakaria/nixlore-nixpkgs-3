From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reredirect: init at 0.2
Date: Sat, 31 Aug 2019 16:16:26 +0000
Message-ID: <62868.rc319729077@nixpkgs.nixlore.dev>
In-Reply-To: <62868.r282311797@nixpkgs.nixlore.dev>
References: <62868@nixpkgs.nixlore.dev> <62868.r282311797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62868#discussion_r319729077
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5112,7 +5112,7 @@
>    };
>    tobim = {
>      email = "nix@tobim.fastmail.fm";
> -    github = "tobimpub";
> +    github = "tobim";

As per brand new policy if you set `github` you must also set `githubid`. Your `githubid` is [858790](https://api.github.com/users/tobim);
