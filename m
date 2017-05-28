From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New coq head
Date: Sun, 28 May 2017 13:31:22 +0000
Message-ID: <26180.rc118841265@nixpkgs.nixlore.dev>
In-Reply-To: <26180.patch.1d0272646869@nixpkgs.nixlore.dev>
References: <26180@nixpkgs.nixlore.dev> <26180.patch.1d0272646869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26180#discussion_r118841265
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17793,7 +17793,9 @@ with pkgs;
>    coq_8_4 = coqPackages_8_4.coq;
>    coq_8_5 = coqPackages_8_5.coq;
>    coq_8_6 = coqPackages_8_6.coq;
> -  coq_HEAD = callPackage ../applications/science/logic/coq/HEAD.nix {};
> +  coq_HEAD = callPackage ../applications/science/logic/coq {
> +    version = "8.7pre-2017-05-28";

https://github.com/NixOS/nixpkgs/issues/26108 and https://github.com/NixOS/nixpkgs/pull/26173
