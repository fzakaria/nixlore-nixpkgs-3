From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] berglas: 0.5.0 -> 0.5.1
Date: Sat, 14 Mar 2020 16:26:39 +0000
Message-ID: <82588.rc392600471@nixpkgs.nixlore.dev>
In-Reply-To: <82588.patch.98aa4da995c2@nixpkgs.nixlore.dev>
References: <82588@nixpkgs.nixlore.dev> <82588.patch.98aa4da995c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82588#discussion_r392600471
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/berglas/default.nix b/pkgs/tools/admin/berglas/default.nix
> @@ -3,20 +3,20 @@
> [...]
> +  version = "0.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "GoogleCloudPlatform";
>      repo = "berglas";
> -    rev = "v0.5.0";
> -    sha256 = "1y5w2czipwj069w4zxnyb9xqv5mx0yjjramykf3vm3q478bk3rm7";
> +    rev = "v0.5.1";

```suggestion
    rev = "v${version}";
```
