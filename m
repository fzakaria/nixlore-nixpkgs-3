From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R package download succeeding in spite of failing from cran.stat.unipd.it
Date: Wed, 09 Dec 2015 22:13:29 +0000
Message-ID: <11584.c163414974@nixpkgs.nixlore.dev>
In-Reply-To: <11584@nixpkgs.nixlore.dev>
References: <11584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11584#issuecomment-163414974
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, this error does not occur on current `master`:

```
$ nix-build ~/.nix-defexpr -A rPackages.maps
/nix/store/78ywbc5blf23sl1i5zyx1hddqarmdsxv-r-maps-3.0.0-2
```
