From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodesPackages.insect: init at 5.4.0
Date: Sun, 26 Jan 2020 03:16:36 +0000
Message-ID: <70652.rc370970647@nixpkgs.nixlore.dev>
In-Reply-To: <70652.patch.c9d385ee327e@nixpkgs.nixlore.dev>
References: <70652@nixpkgs.nixlore.dev> <70652.patch.c9d385ee327e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70652#discussion_r370970647
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -55,6 +55,7 @@
>  , "hueadm"
>  , "imapnotify"
>  , "indium"
> +, "insect"

Update this to v5.4.0, which gets rid of the `bower` dependency
