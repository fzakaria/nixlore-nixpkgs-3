From: "dduan" <dduan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tre-command: init at 0.2.2
Date: Sun, 03 Nov 2019 21:05:49 +0000
Message-ID: <72738.rc341872422@nixpkgs.nixlore.dev>
In-Reply-To: <72738.rc341872396@nixpkgs.nixlore.dev>
References: <72738@nixpkgs.nixlore.dev> <72738.rc341872396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72738#discussion_r341872422
X-GitHub-Login: dduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21304,6 +21304,8 @@ in
>  
>    tdrop = callPackage ../applications/misc/tdrop { };
>  
> +  tre-command = callPackage ../tools/system/tre {};

yes, there's a existing library named `tre` here already.
