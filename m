From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: default to subversion_1_10
Date: Thu, 09 Aug 2018 23:32:09 +0000
Message-ID: <44800.rc209109243@nixpkgs.nixlore.dev>
In-Reply-To: <44800.rc208808401@nixpkgs.nixlore.dev>
References: <44800@nixpkgs.nixlore.dev> <44800.rc208808401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44800#discussion_r209109243
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18498,7 +18498,7 @@ with pkgs;
>      })
>      subversion18 subversion19 subversion_1_10;
>  
> -  subversion = pkgs.subversion19;

[Here](http://subversion.apache.org/download.cgi#supported-releases) it seems that 1.9 will be supported until 1.11 is released. I think we should keep 1.9, but remove 1.8.
