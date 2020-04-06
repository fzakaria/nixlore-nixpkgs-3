From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Mon, 06 Apr 2020 13:57:09 +0000
Message-ID: <72074.c609811225@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-609811225
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra is triggered manually for good reasons but would it be possible to configure hydra to rebuild automatically some basic packages like gcc ? (and also disabling the darwin platform since it doesn't help much in finding bugs, rather the contrary ). I would like to fix the build of for instance qt4 (I got a local fix) but having to rebuild gcc is too much.
