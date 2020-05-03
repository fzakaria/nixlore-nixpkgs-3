From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sun, 03 May 2020 08:27:01 +0000
Message-ID: <86459.c623074105@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#issuecomment-623074105
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understood the question, but I'll try to answer: On my machine, I might add/remove fonts when I need or don't need something. It might be related to development that I try different fonts or I might just want to experiment with different styles in my desktop environment, some applications or text editors.

I just don't understand why can't you settle down on a set of fonts and forget about it...

My overall thoughts are that this doesn't worth the effort. There are so many things worth improving in Nixpkgs which will require Nix skills such as yours :). Here are a few examples I think about instantly:

- https://github.com/NixOS/nixpkgs/issues/56398
- https://github.com/NixOS/nixpkgs/pull/85103
- https://discourse.nixos.org/t/structured-cmakeflags-attrs/6261 / https://github.com/NixOS/nixpkgs/pull/72074
