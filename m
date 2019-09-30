From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.james-yu.latex-workshop: init at 8.2.0
Date: Mon, 30 Sep 2019 13:51:52 +0000
Message-ID: <69816.rc329588138@nixpkgs.nixlore.dev>
In-Reply-To: <69816.patch.3fbbab6bfd7f@nixpkgs.nixlore.dev>
References: <69816@nixpkgs.nixlore.dev> <69816.patch.3fbbab6bfd7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69816#discussion_r329588138
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -36,6 +36,18 @@ in
> [...]
> +    mktplcRef = {
> +        name = "wal";
> +        publisher = "cmschuetz12";
> +        version = "0.1.0";
> +        sha256 = "0q089jnzqzhjfnv0vlb5kf747s3mgz64r7q3zscl66zb2pz5q4zd";
> +    };
> +    meta = with stdenv.lib; {
> +      license = stdenv.lib.licenses.mit;

```suggestion
      license = licenses.mit;
```
