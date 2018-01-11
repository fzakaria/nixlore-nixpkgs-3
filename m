From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 10:12:01 +0000
Message-ID: <33715.rc160911732@nixpkgs.nixlore.dev>
In-Reply-To: <33715.rc160889572@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.rc160889572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r160911732
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diff_cover/default.nix b/pkgs/development/python-modules/diff_cover/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.0.2";
> +
> +  LC_ALL = "en_US.UTF-8";
> +
> +  src = fetchFromGitHub {
> +    owner = "Bachmann1234";
> +    repo = "diff-cover";
> +    rev = "85c30959c8ed2aa3848f400095a2418f15bb7777";

https://github.com/NixOS/nixpkgs/pull/33715#discussion_r160911681
