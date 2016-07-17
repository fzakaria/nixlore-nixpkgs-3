From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 6.9.3-9 -> 6.9.5-2
Date: Sun, 17 Jul 2016 16:31:38 +0000
Message-ID: <16958.c233190517@nixpkgs.nixlore.dev>
In-Reply-To: <16958@nixpkgs.nixlore.dev>
References: <16958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16958#issuecomment-233190517
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis false negative:

```
*** Downloading ‘https://cache.nixos.org/nar/11cwvq369bk5kgsqkwnf6b8rpjj6gy4cjvh3fnxb3ca366pmzxyg.nar.xz’ to ‘/nix/store/cjiv33k4qjm11x380bzkagzv9fdrw78m-digikam-4.12.0.tar.bz2’...

curl: (18) transfer closed with 82103020 bytes remaining to read

/nix/store/hs8lf8v9qqfs9m3jqmm97nqg7wg9dqjw-xz-5.2.1/bin/xz: (stdin): Unexpected end of input

error: unexpected end-of-file

download of ‘https://cache.nixos.org/nar/1idwx80hilfgg0wxcma06xfwdsyx2gpxn7m06iimlpkrr8pl2a06.nar.xz’ failed: No such file or directory

could not download ‘/nix/store/n24dm7vrziv0bbw7hsdkc4dj1n9yh96r-calligra-2.9.11.tar.xz’ from any binary cache

fetching path ‘/nix/store/n24dm7vrziv0bbw7hsdkc4dj1n9yh96r-calligra-2.9.11.tar.xz’ failed with exit code 1

fetching path ‘/nix/store/ngpb0fbb2fs8b7cs2mlfl9gy42r00b55-disorderfs_0.4.2.orig.tar.gz’...
```
