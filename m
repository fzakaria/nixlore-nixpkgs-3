From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azcopy: 10.0.1 -> 10.3.2
Date: Mon, 09 Dec 2019 12:40:36 +0000
Message-ID: <73613.rc355426810@nixpkgs.nixlore.dev>
In-Reply-To: <73613.patch.0709d4eb320a@nixpkgs.nixlore.dev>
References: <73613@nixpkgs.nixlore.dev> <73613.patch.0709d4eb320a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73613#discussion_r355426810
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azcopy/default.nix b/pkgs/development/tools/azcopy/default.nix
> @@ -1,20 +1,24 @@
> [...]
> +  version = "10.3.2";
>  
>    src = fetchFromGitHub {
>      owner = "Azure";
>      repo = "azure-storage-azcopy";
> -    rev = revision;
> -    sha256 = "0v1qli01nnx81186q1d2556w457qkbwypq6yy89ns52pqg941arp";
> +    rev = "v10.3.2";

```suggestion
    rev = "v${version}";
```
