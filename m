From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uq: init at 2018-05-27
Date: Sat, 24 Aug 2019 11:51:05 +0000
Message-ID: <67380.rc317355260@nixpkgs.nixlore.dev>
In-Reply-To: <67380.patch.c11fd45c244b@nixpkgs.nixlore.dev>
References: <67380@nixpkgs.nixlore.dev> <67380.patch.c11fd45c244b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67380#discussion_r317355260
X-GitHub-Login: aanderse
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

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
