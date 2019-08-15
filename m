From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apfs-fuse: init at 20190723
Date: Thu, 15 Aug 2019 20:13:13 +0000
Message-ID: <66661.rc314478522@nixpkgs.nixlore.dev>
In-Reply-To: <66661.patch.07575544be71@nixpkgs.nixlore.dev>
References: <66661@nixpkgs.nixlore.dev> <66661.patch.07575544be71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66661#discussion_r314478522
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1484,6 +1484,11 @@
>      github = "eadwu";
>      name = "Edmund Wu";
>    };
> +  ealasu = {

Please have this as a separate commit, before the other.
