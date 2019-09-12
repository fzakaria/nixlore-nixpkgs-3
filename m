From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf: 1.14.0 -> 1.16.1
Date: Thu, 12 Sep 2019 06:25:06 +0000
Message-ID: <68506.c530684368@nixpkgs.nixlore.dev>
In-Reply-To: <68506@nixpkgs.nixlore.dev>
References: <68506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68506#issuecomment-530684368
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it will require some more work as a nix-review gives
```
https://github.com/NixOS/nixpkgs/pull/68506
4 package failed to build:
k2pdfopt llpp system-config-printer zathura

5 package were build:
cups-filters jfbpdf jfbview mupdf splix
```
