From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.libffi fails in test suite
Date: Sun, 16 Feb 2020 17:58:14 +0000
Message-ID: <79863.c586734305@nixpkgs.nixlore.dev>
In-Reply-To: <79863@nixpkgs.nixlore.dev>
References: <79863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79863#issuecomment-586734305
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * In that build, apparently I can no longer `previous.fetchurl.override`, it says `value is a function while a set was expected`.

My bad, I ran the wrong commit.

This is the real build: https://buildkite.com/nh2/static-haskell-nix/builds/294

#80006 does seem to fix the problem; my `working` set already succeeded ~(other package sets still building)~ all green.
