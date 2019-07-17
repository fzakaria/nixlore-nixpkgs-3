From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Wed, 17 Jul 2019 02:40:39 +0000
Message-ID: <47764.c512078125@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-512078125
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not work anymore on `nixos-unstable` channel because `xkeyboard-config` is updated.
Can be fixed by renaming `rules/base.xml.in` to `rules/base.xml` and removing `cp rules/base.xml.in rules/base.evdev.xml.in`.
