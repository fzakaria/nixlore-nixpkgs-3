From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mass-replace_`license_=3D_"foo"`_with_licenses.=E2=80=A6?=
Date: Sat, 21 Jun 2014 07:51:28 +0000
Message-ID: <2999.c46747317@nixpkgs.nixlore.dev>
In-Reply-To: <2999@nixpkgs.nixlore.dev>
References: <2999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2999#issuecomment-46747317
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also worth having a look at the [devscripts](https://packages.debian.org/wheezy/devscripts) package from Debian:
```
- licensecheck: attempt to determine the license of source files
```
A `licensecheck -r <dir>` should spit out all the licenses of the source files. So it's similar to [oss-license-extract](http://www.monkey.org/~scottij/oss-license-extract.html) mentioned by @cillianderoiste, but haven't tried/reviewed the latter yet.
