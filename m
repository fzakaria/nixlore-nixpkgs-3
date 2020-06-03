From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Wed, 03 Jun 2020 00:52:18 +0000
Message-ID: <82032.rc434251347@nixpkgs.nixlore.dev>
In-Reply-To: <82032.patch.2252fc80677c@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev> <82032.patch.2252fc80677c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#discussion_r434251347
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  name = "rtl88x2bu-git-${kernel.version}-${version}";
> +  version = "2020-03-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "cilynx";
> +    repo = "rtl88x2BU";
> +    rev = "e8040efe1f17d360b36cded30a9dff3f283a2b93";
> +    sha256 = "00b2677q1i6lkjqq5ngk0wk4n5q3vh8bvxxfg2qv7z03p0shqhjk";

```suggestion
    rev = "0f159d7cd937a12b818121cb1f1c4910bd1adc72";
    sha256 = "0flqnvzfdb4wsiiqv9vf5gfwd5fgpjvhs9zhqknnv1cmp8msgw6y";
```
