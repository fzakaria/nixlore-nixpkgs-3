From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uq: init at 2018-05-27
Date: Sat, 24 Aug 2019 14:17:17 +0000
Message-ID: <67380.rc317359026@nixpkgs.nixlore.dev>
In-Reply-To: <67380.rc317355260@nixpkgs.nixlore.dev>
References: <67380@nixpkgs.nixlore.dev> <67380.rc317355260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67380#discussion_r317359026
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uq/default.nix b/pkgs/misc/uq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "118bc2f3b1cf292afdffbc1cb4415d150b323165";
> +    sha256 = "1qqqmdk0v1d3ckasmmw5lbrkvhkv0nws4bzi9cfi1ndhrbvbkbxb";
> +  };
> +
> +  cargoSha256 = "1s22v2wz5h3l5l447zl54bhdk6avkk2ycrbbpxcx1442lllbss4w";
> +
> +  meta = with stdenv.lib; {
> +    description = "a simple, user-friendly alternative to sort | uniq";

:+1:.
