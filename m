From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: init at 4.1.4
Date: Sat, 06 Jul 2019 14:32:22 +0000
Message-ID: <64166.rc300833007@nixpkgs.nixlore.dev>
In-Reply-To: <64166.r258591154@nixpkgs.nixlore.dev>
References: <64166@nixpkgs.nixlore.dev> <64166.r258591154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64166#discussion_r300833007
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprelude/default.nix b/pkgs/development/libraries/libprelude/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "PRELUDE_SPOOL_DIR=\${TMPDIR}"
> +    "PRELUDE_CONFIG_DIR=\${out}/etc"
> +    "localstatedir=\${TMPDIR}"
> +    "sysconfdir=\${out}/etc"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.prelude-siem.org/projects/libprelude;

```suggestion
    homepage = "https://www.prelude-siem.org/projects/libprelude";
```
