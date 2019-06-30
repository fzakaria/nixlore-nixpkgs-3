From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototool: init at 1.8.0
Date: Sun, 30 Jun 2019 17:04:58 +0000
Message-ID: <63887.rc298842001@nixpkgs.nixlore.dev>
In-Reply-To: <63887.patch.3c837e213a5c@nixpkgs.nixlore.dev>
References: <63887@nixpkgs.nixlore.dev> <63887.patch.3c837e213a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63887#discussion_r298842001
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prototool/default.nix b/pkgs/development/tools/prototool/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0m6g5p3jyf0ja5j9rqmw8mhipdqxk7rcxm0plmh65bxk1n22fzjc";
> +  };
> +
> +  modSha256 = "0l4nqb1c1lqqk70l9qwib1azavxlwghi2fv5siwrr5zw4jysz5ml";
> +
> +  subPackages = [ "cmd/prototool" ];

```suggestion
```

I'm not sure you need this unless it's failing to build without it.
