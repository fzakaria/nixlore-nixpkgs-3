From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] getdns: init -> 1.3.0
Date: Tue, 13 Feb 2018 08:47:29 +0000
Message-ID: <34910.rc167793301@nixpkgs.nixlore.dev>
In-Reply-To: <34910@nixpkgs.nixlore.dev>
References: <34910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34910#discussion_r167793301
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +infrastructure for establishing and enhancing cryptographic trust
> +relations. With the development of this API the developers intend to
> +offer application developers a modern and flexible interface that
> +enables end-to-end trust in the DNS architecture, and which will
> +inspire application developers to implement innovative security
> +solutions in their applications.
> +'';
> +    homepage = "https://getdnsapi.net";

Use
```
homepage = https://getdnsapi.net;
```

(URL is a first-class type in Nix.)
