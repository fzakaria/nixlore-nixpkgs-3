From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dasbus: fix version
Date: Sun, 20 Dec 2026 02:10:42 +0000
Message-ID: <604879.rc4990959426@nixpkgs.nixlore.dev>
In-Reply-To: <604879.patch.a7f252485510@nixpkgs.nixlore.dev>
References: <604879@nixpkgs.nixlore.dev> <604879.patch.a7f252485510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604879#discussion_r4990959426
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220021042.EHEL5pzImco4qsCnvdSK45TghYePvaRskSDe0m_3iF4@z>

> diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage {
>    pname = "dasbus";
> -  version = "unstable-11-10-2022";
> +  version = "1.7-unstable-11-10-2022";

```suggestion
  version = "1.7-unstable-2022-11-10";
```
