From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Mon, 23 Dec 2019 11:47:21 +0000
Message-ID: <76233.rc360861728@nixpkgs.nixlore.dev>
In-Reply-To: <76233.patch.07f0607b901a@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.patch.07f0607b901a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r360861728
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -546,6 +546,18 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      fullName = "Non-Profit Open Software License 3.0";
>    };
>  
> +  nvidia_cuda = {

```suggestion
  nvidiaCuda = {
```
Caml case is the default naming scheme in nix/nixpkgs. Is there a particular motivation to deviate here?
