From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress expression should set `dontPatchELF = true`
Date: Fri, 03 Jun 2016 23:10:37 +0000
Message-ID: <15969.c223715827@nixpkgs.nixlore.dev>
In-Reply-To: <15969@nixpkgs.nixlore.dev>
References: <15969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15969#issuecomment-223715827
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not an _actual_ problem, but something that could become a problem in the future. By the way, for pre-built binaries, you probably also always want `dontStrip = true;`.
