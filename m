From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Mon, 12 Oct 2026 18:40:27 +0000
Message-ID: <572500.rc4251262052@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4251262052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012184027.rcOFCRjvuQu2er1z68jA0EPEJQYj56B4RXCgRy5Wy3o@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -28,42 +47,101 @@ let
> [...]
>  
> -  # https://github.com/NixOS/nixpkgs/issues/25959
> -  hardeningDisable = [ "fortify" ];
> -
>    src = fetchFromGitHub {
>      owner = "kata-containers";
>      repo = "kata-containers";
>      rev = version;

```suggestion
    tag = version;
```
