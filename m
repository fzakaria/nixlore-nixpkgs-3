From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 1.2.1 -> 2.0.12
Date: Wed, 11 Apr 2018 14:00:02 +0000
Message-ID: <38704.c380462249@nixpkgs.nixlore.dev>
In-Reply-To: <38704@nixpkgs.nixlore.dev>
References: <38704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38704#issuecomment-380462249
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roconnor-blockstream Thanks for the change. Everythink looks fine now :)

I want to test this with some actual Trezor hardware before merging so it's gonna have to wait until tomorrow (~12h).

I'll also backport this change to `18.03` since it's very newly released and the old `trezord` is unsupported by upstream.
