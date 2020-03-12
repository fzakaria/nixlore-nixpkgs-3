From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Thu, 12 Mar 2020 22:43:40 +0000
Message-ID: <82291.c598464536@nixpkgs.nixlore.dev>
In-Reply-To: <82291@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#issuecomment-598464536
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that, but I get errors:

```error: anonymous function at /home2/nixos/nixpkgs/pkgs/applications/audio/alsamodular-ams/default.nix:1:1 called without required argument 'wrapQtAppsHook', at /home2/nixos/nixpkgs/lib/customisation.nix:69:16```

BTW, am I cluttering up things here? Should I be taking my questions somewhere else?

(I'm trying to follow this: https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt)
