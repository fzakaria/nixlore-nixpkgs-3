From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: pass --enable-readline when interactive mode is enabled
Date: Mon, 16 May 2016 18:24:07 +0000
Message-ID: <15502.c219504193@nixpkgs.nixlore.dev>
In-Reply-To: <15502@nixpkgs.nixlore.dev>
References: <15502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15502#issuecomment-219504193
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is strange because sqlite-interactive works fine on release-16.03 _without_ `--enable-readline` (see e.g. http://hydra.nixos.org/build/35647716/log/raw). I'm guessing this is some `closure-size` fallout.
