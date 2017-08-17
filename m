From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlmap: 1.0.11 -> 1.1
Date: Thu, 17 Aug 2017 16:18:34 +0000
Message-ID: <28314.rc133761011@nixpkgs.nixlore.dev>
In-Reply-To: <28314.rc133440544@nixpkgs.nixlore.dev>
References: <28314@nixpkgs.nixlore.dev> <28314.rc133440544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28314#discussion_r133761011
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21394,11 +21394,13 @@ in {
>    };
>  
>    sqlmap = buildPythonPackage {

@Mic92 moved it out of pythonPackages.
Is the callPackage (https://github.com/NixOS/nixpkgs/pull/28314/files#diff-2afbba83e1b14f9e0c304c769831a0e2R21396) in pythonPackages ok or should I remove that?
