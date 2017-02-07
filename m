From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Tue, 07 Feb 2017 09:05:21 +0000
Message-ID: <22497.rc99773033@nixpkgs.nixlore.dev>
In-Reply-To: <22497.rc99709614@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev> <22497.rc99709614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#discussion_r99773033
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -26314,6 +26314,25 @@ in {
>      };
>    };
>  
> +  vim-vint = buildPythonPackage rec {

Okay. I thought it made sense, I also saw for example pylint being in python-packages.nix. But since the resulting binary isn't strictly related to python, I see why it should be a dedicated package. I can try that :+1:
