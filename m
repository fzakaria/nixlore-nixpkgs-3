From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.attr.out contains no libraries
Date: Sat, 05 Feb 2022 17:32:07 +0000
Message-ID: <51923.c1030665539@nixpkgs.nixlore.dev>
In-Reply-To: <51923@nixpkgs.nixlore.dev>
References: <51923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51923#issuecomment-1030665539
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on 21.11:
```
/nix/store/3f14cjv5xi0w88s5pf9ajir9jip2gyv7-attr-static-x86_64-unknown-linux-musl-2.5.1
/nix/store/3f14cjv5xi0w88s5pf9ajir9jip2gyv7-attr-static-x86_64-unknown-linux-musl-2.5.1/etc
/nix/store/3f14cjv5xi0w88s5pf9ajir9jip2gyv7-attr-static-x86_64-unknown-linux-musl-2.5.1/etc/xattr.conf
/nix/store/3f14cjv5xi0w88s5pf9ajir9jip2gyv7-attr-static-x86_64-unknown-linux-musl-2.5.1/lib
/nix/store/3f14cjv5xi0w88s5pf9ajir9jip2gyv7-attr-static-x86_64-unknown-linux-musl-2.5.1/lib/libattr.a
/nix/store/3f14cjv5xi0w88s5pf9ajir9jip2gyv7-attr-static-x86_64-unknown-linux-musl-2.5.1/lib/libattr.la
```
