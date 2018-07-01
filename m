From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.9; tested on nixos
Date: Sun, 01 Jul 2018 19:03:45 +0000
Message-ID: <42826.c401626181@nixpkgs.nixlore.dev>
In-Reply-To: <42826@nixpkgs.nixlore.dev>
References: <42826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42826#issuecomment-401626181
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sb-concurrency` is a contrib module, it should be possible to nuke just it with less collateral damage than nuking threads completely.

https://gist.githubusercontent.com/7c6f434c/330a2d40f944191688a08ed522d8c77c/raw/15303b7cacccad94842d8c72d73cb67903d3f5d6/sbcl-1.4.9-aarch64.log

Weird results in the module test…
