From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejsonlz4: init at 1.1
Date: Sun, 02 Dec 2018 16:39:40 +0000
Message-ID: <51373.rc238105356@nixpkgs.nixlore.dev>
In-Reply-To: <51373.patch.ac658b00290e@nixpkgs.nixlore.dev>
References: <51373@nixpkgs.nixlore.dev> <51373.patch.ac658b00290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51373#discussion_r238105356
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/dejsonlz4/default.nix b/pkgs/tools/compression/dejsonlz4/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p $out/bin/
> +      cp dejsonlz4 $out/bin/
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      description = " Decompress Mozilla Firefox bookmarks backup files";

```suggestion
      description = "Decompress Mozilla Firefox bookmarks backup files";
```
