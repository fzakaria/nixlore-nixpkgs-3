From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Thu, 04 Apr 2019 16:14:09 +0000
Message-ID: <58962.rc272257510@nixpkgs.nixlore.dev>
In-Reply-To: <58962.rc272239195@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev> <58962.rc272239195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#discussion_r272257510
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    # The build script checks for the presence of .git to determine whether
> +    # submodules were fetched and will throw an error if it's not there.
> +    leaveDotGit = true;
> +  };
> +
> +  buildInputs = [
> +    cmake pkgconfig boost.dev capstone double-conversion graphviz qtxmlpatterns

Done
