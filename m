From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: mkdir /run/user/0
Date: Mon, 09 May 2016 08:43:02 +0000
Message-ID: <14759.c217808233@nixpkgs.nixlore.dev>
In-Reply-To: <14759@nixpkgs.nixlore.dev>
References: <14759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14759#issuecomment-217808233
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the simplest fix would to either set `TMPDIR` to a fixed value (like `/tmp`), or to unset `XDG_RUNTIME_DIR`.
