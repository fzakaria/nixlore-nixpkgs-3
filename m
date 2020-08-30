From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Sun, 30 Aug 2020 10:15:11 +0000
Message-ID: <84068.rc479750501@nixpkgs.nixlore.dev>
In-Reply-To: <84068.patch.4b50012b090e@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.patch.4b50012b090e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r479750501
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3033,6 +3033,12 @@
>      githubId = 1436960;
>      name = "Christoph Hrdinka";
>    };
> +  hrhino = {

I think the convention is to put this into a separate commit titled `maintainers: add hrhino` (added #96666)
