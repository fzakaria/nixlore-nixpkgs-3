From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adoptopenjdk-bin: 11.0.3 -> 11.0.5, 8.0.222 -> 8.0.232 [Security fixes]
Date: Sat, 23 Nov 2019 05:05:01 +0000
Message-ID: <70176.rc349858813@nixpkgs.nixlore.dev>
In-Reply-To: <70176.patch.f6a5319f93e8@nixpkgs.nixlore.dev>
References: <70176@nixpkgs.nixlore.dev> <70176.patch.f6a5319f93e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70176#discussion_r349858813
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/sources.json b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
> @@ -10,16 +10,16 @@
> [...]
> -            "build": "7",
> -            "sha256": "3fbe418368e6d5888d0f15c4751139eb60d9785b864158a001386537fa46f67e",
> -            "url": "https://github.com/AdoptOpenJDK/openjdk11-binaries/releases/download/jdk-11.0.3%2B7/OpenJDK11U-jdk_arm_linux_hotspot_11.0.3_7.tar.gz",
> -            "version": "11.0.3"
> +            "build": "11",
> +            "sha256": "19f16c4b905055a13457d06ce9a107a54289d3828bf3ae378efc6deb908a5572",
> +            "url": "https://github.com/AdoptOpenJDK/openjdk11-binaries/releases/download/jdk-11.0.4%2B11/OpenJDK11U-jdk_arm_linux_hotspot_11.0.4_11.tar.gz",
> +            "version": "11.0.4"

Consider upgrading these to 11.0.5, per https://adoptopenjdk.net/release_notes.html#jdk11_0_5
