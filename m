From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 1.0 -> 1.2
Date: Mon, 08 Apr 2019 01:58:02 +0000
Message-ID: <59130.rc272866686@nixpkgs.nixlore.dev>
In-Reply-To: <59130.patch.225fffd5512e@nixpkgs.nixlore.dev>
References: <59130@nixpkgs.nixlore.dev> <59130.patch.225fffd5512e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59130#discussion_r272866686
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
> @@ -1,31 +1,26 @@
> [...]
> -    sha256 = "0y6azhcmqdx46a9gi7mn8v8p0mhfx2anjm5rj7i69kbr6j8imlbc";
> +    rev    = version;
> +    sha256 = "0yhjlj0z23jw3cf2wfnl98y8q6gikvmhkb8vdm87bd7jw0bdnrfz";
>    };
>  
> -  # 0.9.18 and 1.0 have 2 failing tests but previously we had no tests
> -  patches = [
> -    ./failing_tests.patch

If we no longer need this, please remove the file as well.
