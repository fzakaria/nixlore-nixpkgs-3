From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Mon, 25 Feb 2019 02:17:42 +0000
Message-ID: <56199.c466848707@nixpkgs.nixlore.dev>
In-Reply-To: <56199@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#issuecomment-466848707
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like nixpkgs should move to meson by 19.1 [1], which is a solid few months away?

Drivers work fine right now, though `i965` seems to be missing some features(?) which may be because I need to compile `mesa_noglu` dependencies and friends (got impatient here) to the same version.

[1] https://gitlab.freedesktop.org/mesa/mesa/blob/master/configure.ac#L55
