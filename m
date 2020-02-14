From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Fri, 14 Feb 2020 21:00:05 +0000
Message-ID: <80075.rc379642020@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379642020
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -1,27 +1,26 @@
> [...]
> -        url = "https://storage.googleapis.com/flutter_infra/flutter/051762798888ebea4666c5f9c9f4c0e4d3b3b481/linux-x64/linux-x64-embedder";
> -        sha256 = "15p6cdvi6rajjs6vv79y7vsrwwpg2kk9qlg14891wrmdn9nvpqb4";
> -        postFetch = "${unzip}/bin/unzip $downloadedFile";
> -      })
> -    ];
> +  modSha256 = "019lg3s86965jyqfy83hb52y5rb6g91prsg3ckjxbcnca68lsdja";
> +
> +  src = (fetchFromGitHub {

unnecessary
```suggestion
  src = fetchFromGitHub {
```
