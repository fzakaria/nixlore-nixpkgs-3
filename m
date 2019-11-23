From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adoptopenjdk-bin: 11.0.3 -> 11.0.5, 8.0.222 -> 8.0.232 [Security fixes]
Date: Sat, 23 Nov 2019 04:14:01 +0000
Message-ID: <70176.rc349857576@nixpkgs.nixlore.dev>
In-Reply-To: <70176.patch.f6a5319f93e8@nixpkgs.nixlore.dev>
References: <70176@nixpkgs.nixlore.dev> <70176.patch.f6a5319f93e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70176#discussion_r349857576
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/sources.json b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
> @@ -127,6 +127,18 @@
> [...]
> +            "version": "8.0.222"
> +          },
> +          "armv7l": {
> +            "build": "10",
> +            "sha256": "7b3d6ade8c25adca01095ba66642132d8c87a1a8caf3883850e34778453afcec",
> +            "url": "https://github.com/AdoptOpenJDK/openjdk8-binaries/releases/download/jdk8u222-b10/OpenJDK8U-jdk_arm_linux_hotspot_8u222b10.tar.gz",
> +            "version": "8.0.222"
> +          },

This isn't an upgrade. Perhaps this should be move into a separate PR?
