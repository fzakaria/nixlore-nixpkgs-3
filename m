From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.11.1 -> 1.12.0
Date: Tue, 09 Oct 2018 22:55:52 +0000
Message-ID: <48129.c428380895@nixpkgs.nixlore.dev>
In-Reply-To: <48129@nixpkgs.nixlore.dev>
References: <48129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48129#issuecomment-428380895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48129&attempt_id=271c806d-271f-48f3-af81-d5d4be3363e5)

Attempted: gpgme

Partial log (click to expand)
```
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7c4pkfh3h3akzqyn5lg7jli409wymv7-gpgme-1.12.0-dev/lib  /nix/store/n7c4pkfh3h3akzqyn5lg7jli409wymv7-gpgme-1.12.0-dev/bin
patching script interpreter paths in /nix/store/n7c4pkfh3h3akzqyn5lg7jli409wymv7-gpgme-1.12.0-dev
/nix/store/n7c4pkfh3h3akzqyn5lg7jli409wymv7-gpgme-1.12.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n7c4pkfh3h3akzqyn5lg7jli409wymv7-gpgme-1.12.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/rs8ia0dnqwqnx5jc4xdzynn2pq7yf540-gpgme-1.12.0-info
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rs8ia0dnqwqnx5jc4xdzynn2pq7yf540-gpgme-1.12.0-info
checking for references to /build in /nix/store/rs8ia0dnqwqnx5jc4xdzynn2pq7yf540-gpgme-1.12.0-info...
/nix/store/xwyssy2xvahphdhhpdllihm4h8955l89-gpgme-1.12.0
```
