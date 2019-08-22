From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Thu, 22 Aug 2019 18:24:05 +0000
Message-ID: <67233.rc316822817@nixpkgs.nixlore.dev>
In-Reply-To: <67233.patch.a440dfa1cf79@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.patch.a440dfa1cf79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r316822817
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16951,6 +16951,8 @@ in
>  
>    starship = callPackage ../tools/misc/starship { };
>  
> +  stig = callPackage ../applications/networking/p2p/stig { };

```suggestion
  stig = callPackage ../applications/networking/p2p/stig { python = python3; };
```
