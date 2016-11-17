From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hp-setup is broken
Date: Thu, 17 Nov 2016 10:02:04 +0000
Message-ID: <20438.c261204927@nixpkgs.nixlore.dev>
In-Reply-To: <20438@nixpkgs.nixlore.dev>
References: <20438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20438#issuecomment-261204927
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, https://github.com/NixOS/nixpkgs/commit/787d61d5c712ef3f63d779d1d88b6b805e827c82 is needed as well.

```
$ nix-env  -f https://github.com/NixOS/nixpkgs/archive/787d61d5c712ef3f63d779d1d88b6b805e827c82.tar.gz -iA hplip && hp-setup
```
