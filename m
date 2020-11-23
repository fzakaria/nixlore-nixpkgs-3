From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netcdfcxx4: 4.3.0 -> 4.3.1
Date: Mon, 23 Nov 2020 20:39:29 +0000
Message-ID: <69692.c732413583@nixpkgs.nixlore.dev>
In-Reply-To: <69692@nixpkgs.nixlore.dev>
References: <69692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69692#issuecomment-732413583
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a regression on Darwin.
```
$ hydra-check  netcdfcxx4 --channel nixpkgs/nixpkgs-20.09-darwin --arch=x86_64-darwin
Build Status for netcdfcxx4.x86_64-darwin on nixpkgs/nixpkgs-20.09-darwin
✔ netcdf-cxx4-4.3.0 from 2020-09-20 - https://hydra.nixos.org/build/127602410
```
