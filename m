From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atheme: init at 7.2.10-r2
Date: Wed, 16 Oct 2019 19:42:03 +0000
Message-ID: <71247.rc335672405@nixpkgs.nixlore.dev>
In-Reply-To: <71247@nixpkgs.nixlore.dev>
References: <71247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71247#discussion_r335672405
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/atheme/default.nix b/pkgs/servers/atheme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    url = "https://github.com/atheme/atheme.git";
> +    rev = "v${version}";
> +    sha256 = "1ljlaplx58chvvzbqlr34hfm9p4rfycxr8y2c258i8mrfl8fdlsg";
> +    leaveDotGit = true;
> +  };
> +
> +  meta = {
> +    description = "a set of services for IRC networks";

```suggestion
    description = "A set of services for IRC networks";
```
