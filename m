From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] apacheHttpd: 2.4.33 -> 2.4.35
Date: Thu, 11 Oct 2018 21:54:26 +0000
Message-ID: <48238.c429132130@nixpkgs.nixlore.dev>
In-Reply-To: <48238@nixpkgs.nixlore.dev>
References: <48238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48238#issuecomment-429132130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48238&attempt_id=8d36965d-3aee-48e6-8df1-018189e29b4a)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/v4mbcmyl98fdrlb3rg608dpxxbkk8azb-apache-httpd-2.4.35-man
gzipping man pages under /nix/store/v4mbcmyl98fdrlb3rg608dpxxbkk8azb-apache-httpd-2.4.35-man/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/v4mbcmyl98fdrlb3rg608dpxxbkk8azb-apache-httpd-2.4.35-man
checking for references to /build in /nix/store/v4mbcmyl98fdrlb3rg608dpxxbkk8azb-apache-httpd-2.4.35-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/amfrrcx6bwsfg4il37y69lap4n3lqzma-apache-httpd-2.4.35-doc
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/amfrrcx6bwsfg4il37y69lap4n3lqzma-apache-httpd-2.4.35-doc
checking for references to /build in /nix/store/amfrrcx6bwsfg4il37y69lap4n3lqzma-apache-httpd-2.4.35-doc...
/nix/store/ai76m6pm72l1hk9mq1y2csa78b8hnh5f-apache-httpd-2.4.35
```
