From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.25 -> 4.29
Date: Wed, 01 May 2019 18:57:43 +0000
Message-ID: <60186.rc280176573@nixpkgs.nixlore.dev>
In-Reply-To: <60186.patch.b43d65288088@nixpkgs.nixlore.dev>
References: <60186@nixpkgs.nixlore.dev> <60186.patch.b43d65288088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60186#discussion_r280176573
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/softether/4.29.nix b/pkgs/servers/softether/4.29.nix
> @@ -0,0 +1,228 @@
> [...]
> +            $f
> +      done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "An Open-Source Free Cross-platform Multi-protocol VPN Program";
> +    homepage = https://www.softether.org/;
> +    license = licenses.gpl2;

```suggestion
    license = licenses.asl20;
```
Since https://www.softether.org/5-download/src/190121_switch_to_apache_license
and https://github.com/SoftEtherVPN/SoftEtherVPN_Stable/commit/0e317124ae6e266d8d5c8c5e6b208633b7706af2#diff-9879d6db96fd29134fc802214163b95a
