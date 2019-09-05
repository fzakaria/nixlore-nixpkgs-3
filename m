From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Thu, 05 Sep 2019 21:22:54 +0000
Message-ID: <68135.rc321489184@nixpkgs.nixlore.dev>
In-Reply-To: <68135.patch.f93ea5abe1d2@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev> <68135.patch.f93ea5abe1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#discussion_r321489184
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
> @@ -0,0 +1,239 @@
> [...]
> +  disallowedReferences = [ goBootstrap ];
> +
> +  meta = with stdenv.lib; {
> +    branch = "1.13";
> +    homepage = http://golang.org/;
> +    description = "The Go Programming language";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ cstrahan orivej velovix mic92 rvolosatovs ];

```suggestion
    maintainers = with maintainers; [ cstrahan orivej velovix mic92 rvolosatovs kalbasit ];
```

I missed the preview PRs, do you mind adding me here so moving forward I get review request?
