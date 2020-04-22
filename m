From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Wed, 22 Apr 2020 00:21:51 +0000
Message-ID: <85699.c617477416@nixpkgs.nixlore.dev>
In-Reply-To: <85699@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#issuecomment-617477416
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we have an open source alternative, `maestral`, we should make the package used configurable to support both.

The systemd units would be different for `dropbox` and for `maestral`. Maybe a solution is to let the package install the unit, and the module would use it.
