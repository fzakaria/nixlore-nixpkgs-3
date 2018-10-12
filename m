From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhub: re-enable sqlite plugin / fix aarch64 build
Date: Fri, 12 Oct 2018 11:59:23 +0000
Message-ID: <48021.c429301950@nixpkgs.nixlore.dev>
In-Reply-To: <48021@nixpkgs.nixlore.dev>
References: <48021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48021#issuecomment-429301950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48021&attempt_id=df7de6d4-6e9a-431b-af9c-54f33387a584)

Attempted: uhub

Partial log (click to expand)
```
shrinking /nix/store/v6fqhh79pr44rizcb6dyqw2dn88351cc-uhub-0.5.0-mod_topic/mod_topic.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v6fqhh79pr44rizcb6dyqw2dn88351cc-uhub-0.5.0-mod_topic
checking for references to /build in /nix/store/v6fqhh79pr44rizcb6dyqw2dn88351cc-uhub-0.5.0-mod_topic...
shrinking RPATHs of ELF executables and libraries in /nix/store/ayihfs1v30gpzjb93qpqpyb8zjn41rjz-uhub-0.5.0-mod_no_guest_downloads
shrinking /nix/store/ayihfs1v30gpzjb93qpqpyb8zjn41rjz-uhub-0.5.0-mod_no_guest_downloads/mod_no_guest_downloads.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ayihfs1v30gpzjb93qpqpyb8zjn41rjz-uhub-0.5.0-mod_no_guest_downloads
checking for references to /build in /nix/store/ayihfs1v30gpzjb93qpqpyb8zjn41rjz-uhub-0.5.0-mod_no_guest_downloads...
/nix/store/gmh8q7gzz29lbib25jdsbwy7179gyhx0-uhub-0.5.0
```
