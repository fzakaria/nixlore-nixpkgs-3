From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Thu, 18 Jul 2019 12:57:04 +0000
Message-ID: <65015.c512803514@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-512803514
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce it from Germany/Europe. Maybe a temporary problem of the CDN.

```
[davidak@ethmoid:~]$ nix-shell -p mono -I nixpkgs=https://releases.nixos.org/nixos/unstable/nixos-19.09pre185259.362be9608c3/nixexprs.tar.xz
these paths will be fetched (132.17 MiB download, 503.11 MiB unpacked):
  /nix/store/1bsdnvj90a6akngbi0lqqqdlv3h1pkqh-libgdiplus-5.6.1
  /nix/store/2acc44zvbm4j9dbw2l302sqp8mramda1-mono-5.20.1.27
  /nix/store/dadshmwrrxqsirphbry7n456hhxd8ras-ncurses-6.1-20190112-dev
  /nix/store/qqav3b3hibzs8gr7shbcgjd310wk9xv8-ncurses-6.1-20190112-man
  /nix/store/z0liwi5pish02m3j5vasi3imsqnixs2h-libexif-0.6.21
copying path '/nix/store/qqav3b3hibzs8gr7shbcgjd310wk9xv8-ncurses-6.1-20190112-man' from 'https://cache.nixos.org'...
copying path '/nix/store/z0liwi5pish02m3j5vasi3imsqnixs2h-libexif-0.6.21' from 'https://cache.nixos.org'...
copying path '/nix/store/1bsdnvj90a6akngbi0lqqqdlv3h1pkqh-libgdiplus-5.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dadshmwrrxqsirphbry7n456hhxd8ras-ncurses-6.1-20190112-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2acc44zvbm4j9dbw2l302sqp8mramda1-mono-5.20.1.27' from 'https://cache.nixos.org'...

[nix-shell:~]$ 
```
