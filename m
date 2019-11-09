From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.2.1 -> 4.15.1
Date: Sat, 09 Nov 2019 17:50:49 +0000
Message-ID: <72956.rc344454653@nixpkgs.nixlore.dev>
In-Reply-To: <72956.patch.f56b70378ebc@nixpkgs.nixlore.dev>
References: <72956@nixpkgs.nixlore.dev> <72956.patch.f56b70378ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72956#discussion_r344454653
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18,7 +18,7 @@ let
>    packages = ( self:
>  
>  let
> -  inherit (python.passthru) isPy27 isPy33 isPy34 isPy35 isPy36 isPy37 isPy38 isPy3k isPyPy pythonAtLeast pythonOlder;
> +  inherit (python.passthru) isPy27 isPy2 isPy33 isPy34 isPy35 isPy36 isPy37 isPy38 isPy3k isPyPy pythonAtLeast pythonOlder;

@fridh this used to be exported, and is still set on python itself, was isPy2 removed for a reason?
