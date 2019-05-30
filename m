From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Thu, 30 May 2019 08:29:34 +0000
Message-ID: <62213.rc288903269@nixpkgs.nixlore.dev>
In-Reply-To: <62213.rc288752154@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.rc288752154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r288903269
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
> @@ -0,0 +1,39 @@
> +{ flavor ? ""

The idea was to have multiple builds (like static ones) and flavour them (suffix them) with something like `-x86_64-static-glibc`. I think we can simply override and get rid of the flavor vars. I will adapt it.
