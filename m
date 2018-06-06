From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 22:06:05 +0000
Message-ID: <41365.c395229366@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-395229366
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fribidi` does not have maintainers.
I use `LANG=en_US.UTF-8` so I am not a candidate there.

`clutter-gtk` I left mostly untouched, it is important package and I decided to left it to maintainers who know the stack. It can have `devdoc`, probably this:
https://github.com/NixOS/nixpkgs/blob/dc488634d96cca77d243ef6565f4cc03e2df9503/pkgs/development/libraries/clutter-gtk/default.nix#L17
was before split-packages, if I know what I am talking about.
