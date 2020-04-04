From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catcli: init at 0.5.13
Date: Sat, 04 Apr 2020 05:43:32 +0000
Message-ID: <84078.rc403429365@nixpkgs.nixlore.dev>
In-Reply-To: <84078.patch.aa84e476da8d@nixpkgs.nixlore.dev>
References: <84078@nixpkgs.nixlore.dev> <84078.patch.aa84e476da8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84078#discussion_r403429365
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/catcli/default.nix b/pkgs/tools/filesystems/catcli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  pname = "catcli";
> +  version = "v0.5.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "deadc0de6";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```

As a result of the above.
