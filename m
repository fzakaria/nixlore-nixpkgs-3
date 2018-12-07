From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradcpp: improved aarch64 support
Date: Fri, 07 Dec 2018 10:52:09 +0000
Message-ID: <51585.rc239767305@nixpkgs.nixlore.dev>
In-Reply-To: <51585.rc239586309@nixpkgs.nixlore.dev>
References: <51585@nixpkgs.nixlore.dev> <51585.rc239586309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51585#discussion_r239767305
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tradcpp/aarch64.patch b/pkgs/development/tools/tradcpp/aarch64.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/config.h
> ++++ b/config.h
> +@@ -124,6 +124,8 @@
> + #define CONFIG_CPU "__ppc64__"
> + #elif defined(__ARM__)
> + #define CONFIG_CPU "__ARM__"
> ++#elif defined(__aarch64__)
> ++#define CONFIG_CPU "__aarch64__"

I have sent it to dholland, the maintainer.
