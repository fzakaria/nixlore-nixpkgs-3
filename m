From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: fetch from HTTPS instead of FTP; update meta
Date: Wed, 10 Oct 2018 02:02:28 +0000
Message-ID: <48137.c428412509@nixpkgs.nixlore.dev>
In-Reply-To: <48137@nixpkgs.nixlore.dev>
References: <48137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48137#issuecomment-428412509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48137&attempt_id=cf3bef8c-3371-4ee4-823c-860731b24fed)

Attempted: grub

Partial log (click to expand)
```
these paths will be fetched (5.99 MiB download, 23.62 MiB unpacked):
  /nix/store/a2lmjk0b8lzm7qgj3mv51ihi8hqa3yrx-glibc-2.27
  /nix/store/fr027v1qi71rh35y3vjr9bink8lhzlvr-grub-0.97-73
copying path '/nix/store/a2lmjk0b8lzm7qgj3mv51ihi8hqa3yrx-glibc-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/fr027v1qi71rh35y3vjr9bink8lhzlvr-grub-0.97-73' from 'https://cache.nixos.org'...
/nix/store/fr027v1qi71rh35y3vjr9bink8lhzlvr-grub-0.97-73
```
