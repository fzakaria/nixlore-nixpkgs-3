From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `pkgconfig` reference for `emacs-packages.nix`
Date: Wed, 11 Oct 2017 17:58:59 +0000
Message-ID: <30279.c335895967@nixpkgs.nixlore.dev>
In-Reply-To: <30279@nixpkgs.nixlore.dev>
References: <30279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30279#issuecomment-335895967
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `let` and attrset have similar syntax…

This didn't break eval, this did break a couple of builds, but that is
a hard problem to test quickly.
