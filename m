From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: use lower mutagen version
Date: Tue, 20 Dec 2016 20:06:38 +0000
Message-ID: <21313.rc93314746@nixpkgs.nixlore.dev>
In-Reply-To: <21313.patch.885914a8811b@nixpkgs.nixlore.dev>
References: <21313@nixpkgs.nixlore.dev> <21313.patch.885914a8811b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21313#discussion_r93314746
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15001,6 +15001,28 @@ in {
>      };
>    });
>  
> +  # needed by picard

could you put this in the picard expression instead
