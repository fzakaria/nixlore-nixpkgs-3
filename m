From: "dzabraev" <dzabraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 09:59:29 +0000
Message-ID: <33715.rc160908634@nixpkgs.nixlore.dev>
In-Reply-To: <33715.rc160889572@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.rc160889572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r160908634
X-GitHub-Login: dzabraev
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

If I refer to the last tag, tests will fail. Maybe it is better refer to this commit?
