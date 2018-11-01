From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.platforms: Add more ARM autodetection
Date: Thu, 01 Nov 2018 01:00:36 +0000
Message-ID: <49567.rc229913172@nixpkgs.nixlore.dev>
In-Reply-To: <49567.patch.aa964c82d330@nixpkgs.nixlore.dev>
References: <49567@nixpkgs.nixlore.dev> <49567.patch.aa964c82d330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49567#discussion_r229913172
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -471,6 +471,7 @@ rec {
>        "x86_64-linux" = pc64;
>        "armv5tel-linux" = sheevaplug;
>        "armv6l-linux" = raspberrypi;
> +      "armv7a-linux" = armv7l-hf-multiplatform;

I just learned that the `a` stands for application: http://infocenter.arm.com/help/index.jsp?topic=/com.arm.doc.faqs/ka16827.html and `l` means little endian
