From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Sun, 04 Mar 2018 23:51:22 +0000
Message-ID: <36122.rc172070708@nixpkgs.nixlore.dev>
In-Reply-To: <36122.rc172017937@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.rc172017937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r172070708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21199,6 +21199,8 @@ EOF
>      };
>    };
>  
> +  eduvpn-client = callPackage ../applications/networking/python-eduvpn-client { };

@Mic92 What's your opinion?
