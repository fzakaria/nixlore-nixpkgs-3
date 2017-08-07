From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace "Mac OS X" and "OS X" with "macOS"
Date: Mon, 07 Aug 2017 00:29:45 +0000
Message-ID: <27998.c320542946@nixpkgs.nixlore.dev>
In-Reply-To: <27998@nixpkgs.nixlore.dev>
References: <27998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27998#issuecomment-320542946
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to satisfy the contribution guidelines i changed the first letter to uppercase.

pkgs/os-specific/darwin/cctools/port.nix
```
description = "MacOS Compiler Tools (cross-platform port)";
```

should we keep the original brand name (macOS)?
