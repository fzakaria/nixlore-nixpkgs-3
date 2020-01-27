From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodesPackages.insect: init at 5.4.0
Date: Mon, 27 Jan 2020 21:16:29 +0000
Message-ID: <70652.rc371486606@nixpkgs.nixlore.dev>
In-Reply-To: <70652@nixpkgs.nixlore.dev>
References: <70652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70652#discussion_r371486606
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
> @@ -13,13 +13,13 @@ let
>          sha512 = "nne9/IiQ/hzIhY6pdDnbBtz7DjPTKrY00P/zvPSm5pOFkl6xuGrGnXn/VtTNNfNtAfZ9/1RtehkszU9qcTii0Q==";
>        };
>      };
> -    "ajv-6.10.2" = {

We probably don't need to commit changes to the v12 or v13 package sets when you're just trying to update the v10 one.
