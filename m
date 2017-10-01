From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox fails on Unstable to build
Date: Sun, 01 Oct 2017 12:06:10 +0000
Message-ID: <29982.c333372153@nixpkgs.nixlore.dev>
In-Reply-To: <29982@nixpkgs.nixlore.dev>
References: <29982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29982#issuecomment-333372153
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
root@subi:~# nix-store --verify-path /nix/store/r9pdz70s6rjn1w8zm6sncgg2l6mwys6p-VirtualBox-5.1.26.tar.bz2
path ‘/nix/store/r9pdz70s6rjn1w8zm6sncgg2l6mwys6p-VirtualBox-5.1.26.tar.bz2’ was modified! expected hash ‘a0efe0b41a32c4e6623e22eabd62feb116a2b13faf2f6a5048d712f6ca59bc1b’, got ‘98f9d2a9c048e5cf292f233cc93833e8962ba3a1ef6af8faf04db0f05b837db9’
root@subi:~# 
```
