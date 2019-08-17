From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf: 1.192 -> 1.193
Date: Sat, 17 Aug 2019 20:47:23 +0000
Message-ID: <66770.c522269488@nixpkgs.nixlore.dev>
In-Reply-To: <66770@nixpkgs.nixlore.dev>
References: <66770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66770#issuecomment-522269488
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Use of uninitialized value $ARGV[0] in string eq at ./bdf2psf line 44.
Use of uninitialized value $ARGV[0] in string eq at ./bdf2psf line 44.
Use of uninitialized value $ARGV[0] in string eq at ./bdf2psf line 72.
Use of uninitialized value $ARGV[0] in string eq at ./bdf2psf line 75.
Use of uninitialized value $ARGV[0] in string eq at ./bdf2psf line 83.
Use of uninitialized value $ARGV[0] in split at ./bdf2psf line 94.
Use of uninitialized value $ARGV[1] in split at ./bdf2psf line 95.
Use of uninitialized value $ARGV[2] in split at ./bdf2psf line 96.
Use of uninitialized value $font_size in numeric le (<=) at ./bdf2psf line 101.
Use of uninitialized value $width in numeric eq (==) at ./bdf2psf line 518.
Use of uninitialized value $width in numeric eq (==) at ./bdf2psf line 531.
Use of uninitialized value $width in numeric eq (==) at ./bdf2psf line 544.
Use of uninitialized value $width in concatenation (.) or string at ./bdf2psf line 578.
./bdf2psf: Bad symbols width for non-framebuffer font: 
```
