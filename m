From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 21 Dec 2016 13:16:36 +0000
Message-ID: <21321.rc93435384@nixpkgs.nixlore.dev>
In-Reply-To: <21321.patch.ec9500793666@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev> <21321.patch.ec9500793666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#discussion_r93435384
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27805,6 +27805,36 @@ in {
>      };
>    };
>  
> +  worldengine = buildPythonPackage rec {

Is this a library or just a command line application?
