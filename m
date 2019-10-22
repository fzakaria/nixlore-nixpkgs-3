From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] libck: init at 0.7.0
Date: Tue, 22 Oct 2019 03:03:32 +0000
Message-ID: <71518.rc337316644@nixpkgs.nixlore.dev>
In-Reply-To: <71518.r304946026@nixpkgs.nixlore.dev>
References: <71518@nixpkgs.nixlore.dev> <71518.r304946026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71518#discussion_r337316644
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libck/default.nix b/pkgs/development/libraries/libck/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    longDescription = ''
> +      Concurrency primitives, safe memory reclamation mechanisms and non-blocking (including lock-free) data structures designed to aid in the research, design and implementation of high performance concurrent systems developed in C99+.
> +    '';
> +    license = licenses.asl20;
> +    homepage = "http://concurrencykit.org/";
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = with maintainers; [ chessai ];
> +    inherit version;

remove
```suggestion
```
