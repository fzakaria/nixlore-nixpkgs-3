From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: improve cli module
Date: Thu, 23 Jan 2020 10:55:52 +0000
Message-ID: <78337.rc370051909@nixpkgs.nixlore.dev>
In-Reply-To: <78337.patch.88a7f65c834e@nixpkgs.nixlore.dev>
References: <78337@nixpkgs.nixlore.dev> <78337.patch.88a7f65c834e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78337#discussion_r370051909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -37,11 +37,13 @@ let
>      licenses = callLibs ./licenses.nix;
>      systems = callLibs ./systems;
>  
> +    # data generation


```suggestion
    # serialization
```
