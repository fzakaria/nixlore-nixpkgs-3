From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 15:12:57 +0000
Message-ID: <27536.rc130636407@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc130635158@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc130635158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130636407
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash b/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash
> @@ -0,0 +1,103 @@
> [...]
> +                ;;
> +            -L)
> +                echo "cctools LD does not support '-L foo' or '-l foo'" >&2
> +                exit 1
> +                ;;
> +            -l)
> +                echo "cctools LD does not support '-L foo' or '-l foo'" >&2
> +                exit 1

Well, I suppose the man page could be wrong. I thought i tested too but let me double check.
