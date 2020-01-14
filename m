From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock-fancy
Date: Tue, 14 Jan 2020 09:12:08 +0000
Message-ID: <77284.c574076559@nixpkgs.nixlore.dev>
In-Reply-To: <77284@nixpkgs.nixlore.dev>
References: <77284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77284#issuecomment-574076559
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually not working, can't build it
```
installing 'swaylock-fancy-unstable-2019-03-31'
these derivations will be built:
  /nix/store/rcjqja6g7ndwy261r3z743s28w2lripp-source.drv
  /nix/store/i5h8w2rfq039212d1ayn41m9jiyamfli-swaylock-fancy-unstable-2019-03-31.drv
building '/nix/store/rcjqja6g7ndwy261r3z743s28w2lripp-source.drv'...

trying https://github.com/Big-B/swaylock-fancy-unstable/archive/35618ceec70338047355b6b057825e68f16971b5.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/rcjqja6g7ndwy261r3z743s28w2lripp-source.drv' failed with exit code 1
cannot build derivation '/nix/store/i5h8w2rfq039212d1ayn41m9jiyamfli-swaylock-fancy-unstable-2019-03-31.drv': 1 dependencies couldn't be built
error: build of '/nix/store/i5h8w2rfq039212d1ayn41m9jiyamfli-swaylock-fancy-unstable-2019-03-31.drv' failed
```
