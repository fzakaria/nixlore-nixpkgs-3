From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MozPhab: init at 0.1.74
Date: Sun, 02 Feb 2020 11:11:16 +0000
Message-ID: <79012.rc373837276@nixpkgs.nixlore.dev>
In-Reply-To: <79012@nixpkgs.nixlore.dev>
References: <79012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79012#discussion_r373837276
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5777,6 +5777,11 @@
>        fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97";
>      }];
>    };
> +  raboof = {

Adding yourself as a maintainer is preferred to be a separate commit.
Something like, `maintainers: add raboof`. Then apply the MozPhab commit.
