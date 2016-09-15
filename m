From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: 0.19.6 -> 0.19.7
Date: Thu, 15 Sep 2016 15:37:32 +0000
Message-ID: <18623.c247364376@nixpkgs.nixlore.dev>
In-Reply-To: <18623@nixpkgs.nixlore.dev>
References: <18623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18623#issuecomment-247364376
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis filled up:

```
fetching path â€˜/nix/store/byy7fnz2gqkfzwg2hy2iqd6cs4rbfw16-argyllcms-1.8.3â€™...

*** Downloading â€˜https://cache.nixos.org/nar/01z44lskwyz9zyy6x91b199fgcvw96w5bnz1zk2nizv8dbhphq9k.nar.xzâ€™ to â€˜/nix/store/byy7fnz2gqkfzwg2hy2iqd6cs4rbfw16-argyllcms-1.8.3â€™...
error: preallocating file of 4347760 bytes: No space left on device
curl: (23) Failed writing body (1616 != 16384)
download of â€˜https://cache.nixos.org/nar/0qvn83yczvshjy7m1rf34z0fnxx58icc8wyc61i3p5w356ld8m7y.nar.xzâ€™ failed: No such file or directory
could not download â€˜/nix/store/9nij5nc6lh04prq1gzlh8wwrg1ghqfvl-ghc-8.0.1â€™ from any binary cache
fetching path â€˜/nix/store/9nij5nc6lh04prq1gzlh8wwrg1ghqfvl-ghc-8.0.1â€™ failed with exit code 1
```
