From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.ipykernel: skip test_unc_paths on darwin
Date: Mon, 11 May 2020 22:04:53 +0000
Message-ID: <87628.rc423346660@nixpkgs.nixlore.dev>
In-Reply-To: <87628.patch.2ba8502a9f83@nixpkgs.nixlore.dev>
References: <87628@nixpkgs.nixlore.dev> <87628.patch.2ba8502a9f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87628#discussion_r423346660
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
> @@ -42,6 +42,9 @@ buildPythonPackage rec {
>      "test_subprocess_print"
>      "test_subprocess_error"
>      "test_ipython_start_kernel_no_userns"
> +    
> +    # see https://github.com/NixOS/nixpkgs/issues/87626

```suggestion
    # https://github.com/ipython/ipykernel/issues/506
```
