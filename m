From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradcpp: improved aarch64 support
Date: Tue, 22 Jan 2019 17:08:49 +0000
Message-ID: <51585.rc249875974@nixpkgs.nixlore.dev>
In-Reply-To: <51585.rc239586309@nixpkgs.nixlore.dev>
References: <51585@nixpkgs.nixlore.dev> <51585.rc239586309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51585#discussion_r249875974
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

I got a response:

```
On Fri, Dec 07, 2018 at 10:51:46AM +0000, J?rg Thalheim wrote:
 > This has been added in https://github.com/NixOS/nixpkgs/pull/51585

Several people sent this in more or less at once... anyway I just
posted a new tarball (0.5.3) with this and a few other similar bits.

Thanks.
```
