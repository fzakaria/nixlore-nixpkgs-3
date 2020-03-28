From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ntlm-auth: 1.0.3 -> 1.4.0 to fix build
Date: Sat, 28 Mar 2020 15:24:14 +0000
Message-ID: <83560.rc399674114@nixpkgs.nixlore.dev>
In-Reply-To: <83560.patch.97f09ff09fcc@nixpkgs.nixlore.dev>
References: <83560@nixpkgs.nixlore.dev> <83560.patch.97f09ff09fcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83560#discussion_r399674114
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ntlm-auth/default.nix b/pkgs/development/python-modules/ntlm-auth/default.nix
> @@ -28,7 +29,7 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      description = "Calculates NTLM Authentication codes";
> -    homepage = https://github.com/jborean93/ntlm-auth;
> +    homepage = "https://github.com/jborean93/ntlm-auth";
>      license = licenses.lgpl3;

```suggestion
    license = licenses.mit;
```

From https://github.com/jborean93/ntlm-auth/releases/tag/v1.1.0

> License change to MIT
