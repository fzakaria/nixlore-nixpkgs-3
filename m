From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antfs-cli and openant: init at unstable-2017-02-11
Date: Sun, 12 Feb 2017 20:28:52 +0000
Message-ID: <22713.rc100703380@nixpkgs.nixlore.dev>
In-Reply-To: <22713.patch.59d2eeff841f@nixpkgs.nixlore.dev>
References: <22713@nixpkgs.nixlore.dev> <22713.patch.59d2eeff841f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22713#discussion_r100703380
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -169,6 +169,26 @@ in {
>      };
>    };
>  
> +  antfs-cli = buildPythonApplication rec {

Since this is an application, it should go into the directory structure similarly to garmin-uploader.
