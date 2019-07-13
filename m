From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-xpanes: init at 4.1.0
Date: Sat, 13 Jul 2019 19:37:13 +0000
Message-ID: <60390.rc303216435@nixpkgs.nixlore.dev>
In-Reply-To: <60390.patch.27fc24a1419d@nixpkgs.nixlore.dev>
References: <60390@nixpkgs.nixlore.dev> <60390.patch.27fc24a1419d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60390#discussion_r303216435
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-xpanes/default.nix b/pkgs/tools/misc/tmux-xpanes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    # Perform installation.
> +    install -m 755 bin/* $out/bin/
> +    install -m 644 man/*.1 $out/share/man/man1/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "tmux-based terminal divider";

```suggestion
    description = "Awesome tmux-based terminal divider";
```
This is what they call it on their homepage, and it fits the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) rule better.
