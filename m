From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patool: init at 1.12
Date: Mon, 11 Nov 2019 20:30:50 +0000
Message-ID: <73209.rc344896545@nixpkgs.nixlore.dev>
In-Reply-To: <73209.patch.c94ed8e835ea@nixpkgs.nixlore.dev>
References: <73209@nixpkgs.nixlore.dev> <73209.patch.c94ed8e835ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73209#discussion_r344896545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6457,6 +6457,7 @@ in {
>  
>    managesieve = callPackage ../development/python-modules/managesieve { };
>  
> +  patool = callPackage ../tools/archivers/patool { };

even though it's not strictly alphabetized, do you mind attempting to do so?
