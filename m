From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm: 6.0 -> 6.1
Date: Thu, 12 Nov 2015 10:59:29 +0000
Message-ID: <10972.c156072974@nixpkgs.nixlore.dev>
In-Reply-To: <10972@nixpkgs.nixlore.dev>
References: <10972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10972#issuecomment-156072974
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is odd. Given that at least one file in the source archive contains a version string, I'd expect a different checksum even if nothing else changed between versions.

```
$ wget http://dl.suckless.org/dwm/dwm-6.{0,1}.tar.gz
$ sha256sum *.tar.gz
b2b9483de69259eeea56844899bb2385158d3e79a42d82b10c142099fc8eeb56  dwm-6.0.tar.gz
c2f6c56167f0acdbe3dc37cca9c1a19260c040f2d4800e3529a21ad7cce275fe  dwm-6.1.tar.gz
```
