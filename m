From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: init at 4.1.4
Date: Sat, 06 Jul 2019 14:31:39 +0000
Message-ID: <64166.rc300832971@nixpkgs.nixlore.dev>
In-Reply-To: <64166.r258591154@nixpkgs.nixlore.dev>
References: <64166@nixpkgs.nixlore.dev> <64166.r258591154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64166#discussion_r300832971
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnet/1.1.nix b/pkgs/development/libraries/libnet/1.1.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  installFlags = [
> +    "sysconfdir=\${out}/etc"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/sam-github/libnet;

```suggestion
    homepage = "https://github.com/sam-github/libnet";
```
