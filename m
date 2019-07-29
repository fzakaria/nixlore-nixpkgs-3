From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Mon, 29 Jul 2019 07:51:37 +0000
Message-ID: <62708.rc308095123@nixpkgs.nixlore.dev>
In-Reply-To: <62708.patch.1991fc2cae4f@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.patch.1991fc2cae4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r308095123
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2722,6 +2722,11 @@
>      github = "ktf";
>      name = "Giuluo Eulisse";
>    };
> +  ktor = {

Can you put this in a separate commit?
```
maintainers: add ktor
```
