From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress: dfhack fatal error
Date: Mon, 05 Nov 2018 14:04:20 +0000
Message-ID: <49779.c435886164@nixpkgs.nixlore.dev>
In-Reply-To: <49779@nixpkgs.nixlore.dev>
References: <49779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49779#issuecomment-435886164
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is in this commit 0d57159eca8f3bfc2d009da57a253298d127d0e4
It fixes the vanilla build, but in turn leaves dfhack unusable.
@Lassulus can you take a look?
