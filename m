From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUA_PATH and LUA_CPATH wrongly defined in prosodyctl
Date: Sun, 10 Jul 2016 07:21:40 +0000
Message-ID: <16816.c231574945@nixpkgs.nixlore.dev>
In-Reply-To: <16816@nixpkgs.nixlore.dev>
References: <16816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16816#issuecomment-231574945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3afa246 the variable definition is double-quoted in the resulting wrapper, and it seems fine to me. Unfortunately, the _nixos-unstable_ channel is still stuck on your commit.
