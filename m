From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Thu, 27 Dec 2018 15:13:20 +0000
Message-ID: <52201.rc244170828@nixpkgs.nixlore.dev>
In-Reply-To: <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r244170828
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Render gifs as ASCII art in your cli";
> +    longDescription = "Takes in a GIF, short video, or a query to the Tenor GIF API and converts it to animated ASCII art.";
> +    homepage = https://github.com/google/gif-for-cli;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ Scriptkiddi ];
> +    platforms = platforms.unix;

```suggestion
```
