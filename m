From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjas2: init at 0.2.0
Date: Thu, 09 Apr 2020 15:58:34 +0000
Message-ID: <84302.rc406308663@nixpkgs.nixlore.dev>
In-Reply-To: <84302.patch.ad6277915e28@nixpkgs.nixlore.dev>
References: <84302@nixpkgs.nixlore.dev> <84302.patch.ad6277915e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84302#discussion_r406308663
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ninjas2/default.nix b/pkgs/applications/audio/ninjas2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  mkdir -p $out/bin
> +  cp bin/ninjas2 $out/bin
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/clearly-broken-software/ninjas2;

```suggestion
    homepage = "https://github.com/clearly-broken-software/ninjas2";
```
