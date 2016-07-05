From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: single binary build
Date: Tue, 05 Jul 2016 14:01:48 +0000
Message-ID: <16406.c230486724@nixpkgs.nixlore.dev>
In-Reply-To: <16406@nixpkgs.nixlore.dev>
References: <16406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-230486724
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a "quick" fix I'd modify coreutils to use symlink for `env` (and I'd leave the shebang way for other utilities). It would be a mass rebuild, but ATM I can't see and quickly produce any other implementation with comparable likelihood of failing in some common setup.
