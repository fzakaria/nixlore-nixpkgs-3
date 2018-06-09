From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: 2.6.3 -> 2.7
Date: Sat, 09 Jun 2018 07:28:14 +0000
Message-ID: <41701.c395947591@nixpkgs.nixlore.dev>
In-Reply-To: <41701@nixpkgs.nixlore.dev>
References: <41701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41701#issuecomment-395947591
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin would become a regression, apparently, as it seems to build now: https://hydra.nixos.org/job/nixpkgs/trunk/gperftools.x86_64-darwin

EDIT: the real error there is
```
error: 'operator delete[]' is unavailable: introduced in macOS 10.12
```
