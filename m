From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf: 1.14.0 -> 1.16.1
Date: Sat, 14 Sep 2019 17:17:45 +0000
Message-ID: <68506.c531497161@nixpkgs.nixlore.dev>
In-Reply-To: <68506@nixpkgs.nixlore.dev>
References: <68506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68506#issuecomment-531497161
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review can now build all of them
```
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/teto/.cache/nix-review/rev-2390e3f97f88dabb664e22f0d31b6deff18b4a3c/build.nix
[15 built, 27 copied (137.8 MiB), 23.5 MiB DL]
9 package were build:
cups-filters jfbpdf jfbview k2pdfopt llpp mupdf splix system-config-printer zathura

```
I've just started the binaries, they look fine.
