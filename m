From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Sat, 04 Apr 2020 11:31:51 +0000
Message-ID: <83224.rc403459613@nixpkgs.nixlore.dev>
In-Reply-To: <83224.patch.c5a12e33d29e@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.patch.c5a12e33d29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r403459613
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Simplified Satisfiability Solver";
> +    maintainers = with maintainers; [ shnarazk ];
> +    platforms = platforms.unix;
> +    license = licenses.mit;
> +    homepage = http://fmv.jku.at/cadical;

```suggestion
    homepage = "http://fmv.jku.at/cadical";
```

https://github.com/NixOS/rfcs/pull/45
