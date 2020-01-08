From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrsh: init at 2020-01-08
Date: Wed, 08 Jan 2020 11:31:56 +0000
Message-ID: <77307.rc364186945@nixpkgs.nixlore.dev>
In-Reply-To: <77307.patch.dd78f9c24736@nixpkgs.nixlore.dev>
References: <77307@nixpkgs.nixlore.dev> <77307.patch.dd78f9c24736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77307#discussion_r364186945
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/mrsh/default.nix b/pkgs/shells/mrsh/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ readline ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A minimal POSIX shell";
> +    homepage = https://mrsh.sh;

Quoting URLs is preferred now.

```suggestion
    homepage = "https://mrsh.sh";
```
