From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-of-theseus: fix wrong version
Date: Sat, 02 Jan 2027 05:35:01 +0000
Message-ID: <610439.rc5120882425@nixpkgs.nixlore.dev>
In-Reply-To: <610439.patch.69fca18d9592@nixpkgs.nixlore.dev>
References: <610439@nixpkgs.nixlore.dev> <610439.patch.69fca18d9592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610439#discussion_r5120882425
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102053501.216HsFcI5xcxORmKBLFt12TuQnoVtrAGJCKsQOgwJv8@z>

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -1,16 +1,25 @@
> [...]
>    python3Packages,
>    fetchFromGitHub,
>    lib,
> +  writeShellApplication,
>  }:
> +let
> +  githubOwner = "erikbern";
> +  githubRepo = "git-of-theseus";

```suggestion
```
