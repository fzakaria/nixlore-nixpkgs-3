From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pydf: init at 12
Date: Thu, 25 Apr 2019 22:29:55 +0000
Message-ID: <60236.rc278755384@nixpkgs.nixlore.dev>
In-Reply-To: <60236.patch.4eaada7e220e@nixpkgs.nixlore.dev>
References: <60236@nixpkgs.nixlore.dev> <60236.patch.4eaada7e220e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60236#discussion_r278755384
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5234,6 +5234,8 @@ in
>  
>    pydb = callPackage ../development/tools/pydb { };
>  
> +  pydf = callPackage ../development/misc/pydf { };

From the ofborg logs  in the Checks tab, this should be:

```suggestion
  pydf = callPackage ../applications/misc/pydf { };
```

This PR is looking pretty good!
