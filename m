From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Mon, 09 Mar 2020 00:42:09 +0000
Message-ID: <75312.rc389424312@nixpkgs.nixlore.dev>
In-Reply-To: <75312.patch.4481a2012f5e@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.patch.4481a2012f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r389424312
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3476,6 +3476,17 @@
> [...]
> +    github = "kaction";
> +    githubId = 44864956;
> +    key = [{
> +      longkeyid = "rsa4096/0x2E20FEEE71FC7D81";
> +      fingerprint = "7214 B3C8 D5FF 8F26 E125  93D5 2E20 FEEE 71FC 7D81";
> +    }];
> +  };
> +

Remove this empty line, please.
