From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odyssey: init at 2019-03-12
Date: Fri, 15 Mar 2019 03:02:30 +0000
Message-ID: <57576.rc265836172@nixpkgs.nixlore.dev>
In-Reply-To: <57576.patch.fef17b195a7d@nixpkgs.nixlore.dev>
References: <57576@nixpkgs.nixlore.dev> <57576.patch.fef17b195a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57576#discussion_r265836172
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/odyssey/default.nix b/pkgs/tools/misc/odyssey/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "odyssey";
> +  version = "2019-03-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "yandex";
> +    repo = "odyssey";

```suggestion
    repo = pname;
```
