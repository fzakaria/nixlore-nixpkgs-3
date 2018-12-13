From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix english in stdenv.xml
Date: Thu, 13 Dec 2018 16:32:28 +0000
Message-ID: <51950.rc241471471@nixpkgs.nixlore.dev>
In-Reply-To: <51950.patch.694d32f47df9@nixpkgs.nixlore.dev>
References: <51950@nixpkgs.nixlore.dev> <51950.patch.694d32f47df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51950#discussion_r241471471
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2500,7 +2500,7 @@ addEnvHooks "$hostOffset" myBashFunction
>       <listitem>
>        <para>
>         This hook will make a build pause instead of stopping when a failure
> -       happen. It prevents nix to cleanup the build environment immediatly and
> +       happen. It prevents nix from cleaning up the build environment immediatly and

```suggestion
       happen. It prevents nix from cleaning up the build environment immediately and
```
