From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bjumblr: init at 0.2
Date: Thu, 09 Apr 2020 16:01:09 +0000
Message-ID: <84241.rc406310309@nixpkgs.nixlore.dev>
In-Reply-To: <84241.patch.f2402e5047f6@nixpkgs.nixlore.dev>
References: <84241@nixpkgs.nixlore.dev> <84241.patch.f2402e5047f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84241#discussion_r406310309
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bjumblr/default.nix b/pkgs/applications/audio/bjumblr/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [
> +    xorg.libX11 cairo lv2 libsndfile
> +  ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/sjaehn/BJumblr;

```suggestion
    homepage = "https://github.com/sjaehn/BJumblr";
```
