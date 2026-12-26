From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterbridge: 1.26.0-unstable-2024-08-27 -> unstable-2026-06-05-5000072
Date: Sat, 26 Dec 2026 18:42:44 +0000
Message-ID: <529989.rc5062219027@nixpkgs.nixlore.dev>
In-Reply-To: <529989.patch.5fcc171532f3@nixpkgs.nixlore.dev>
References: <529989@nixpkgs.nixlore.dev> <529989.patch.5fcc171532f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529989#discussion_r5062219027
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matterbridge/package.nix b/pkgs/by-name/ma/matterbridge/package.nix
> @@ -2,28 +2,31 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "42wim";
> +    owner = "matterbridge-org";
>      repo = "matterbridge";
> -    rev = "c4157a4d5b49fce79c80a30730dc7c404bacd663";
> -    hash = "sha256-ZnNVDlrkZd/I0NWmQMZzJ3RIruH0ARoVKJ4EyYVdMiw=";
> +    rev = "50000724391eec1cf368ba615ee8973dede97a98";

can you rebase and pick a more recent commit? `4441f5a737053b0dd768334afe657e838b4aa2a1` seems to be the last one that passed CI. mainly want to include the [file fix](https://github.com/matterbridge-org/matterbridge/pull/245) from july
