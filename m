From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Sun, 24 Feb 2019 01:52:22 +0000
Message-ID: <56199.c466725507@nixpkgs.nixlore.dev>
In-Reply-To: <56199@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#issuecomment-466725507
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$dev/lib/pkgconfig/*.pc` should be correct now. Though it affects `libGL`, so time to rebuild ~400 packages to test again.

Screwed up again, need to include `/lib/dri` back to the `*.pc`.
