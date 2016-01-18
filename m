From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torbrowser: add .desktop file
Date: Mon, 18 Jan 2016 13:41:55 +0000
Message-ID: <12199.c172529711@nixpkgs.nixlore.dev>
In-Reply-To: <12199@nixpkgs.nixlore.dev>
References: <12199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12199#issuecomment-172529711
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do it like this:

```
$ nix-build -A pkgsi686Linux.torbrowser.src
building path(s) ‘/nix/store/0a9pr1spzv9rsw74jdqgm44bx26sn1jg-tor-browser-linux32-5.0.7_en-US.tar.xz’
output path ‘/nix/store/0a9pr1spzv9rsw74jdqgm44bx26sn1jg-tor-browser-linux32-5.0.7_en-US.tar.xz’ should have sha256 hash ‘1q5mf91xxj1xs4ajj9i6mdhnzqycbdvprkzskx8pl6j9ll2hlsyh’, instead has ‘1401j340348rqwd5c1m8hnxw7qkwpzqfa64q01cp08lz9cxxml4r’
error: build of ‘/nix/store/x3f5mjfd54q212dylhw06xhvjd39lz2k-tor-browser-linux32-5.0.7_en-US.tar.xz.drv’ failed
```
