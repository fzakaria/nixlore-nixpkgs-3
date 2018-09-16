From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] richgo: Init at 0.2.8
Date: Sun, 16 Sep 2018 12:50:03 +0000
Message-ID: <46691.rc217913272@nixpkgs.nixlore.dev>
In-Reply-To: <46691.rc217913103@nixpkgs.nixlore.dev>
References: <46691@nixpkgs.nixlore.dev> <46691.rc217913103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46691#discussion_r217913272
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/richgo/default.nix b/pkgs/development/tools/richgo/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0kbwl3a2gima23zmahk0jxp7wga91bs927a1rp5xl889ikng1n4j";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Enrich `go test` outputs with text decorations.";
> +    homepage = https://github.com/kyoh86/richgo;
> +    license = licenses.mit;

Nice catch! Fixed and added a link to commit
