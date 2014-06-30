From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc_multi: fix ldd on x86_64
Date: Mon, 30 Jun 2014 09:11:43 +0000
Message-ID: <2354.c47510231@nixpkgs.nixlore.dev>
In-Reply-To: <2354@nixpkgs.nixlore.dev>
References: <2354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2354#issuecomment-47510231
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you move the glibc_multi build script out of all-packages.nix? It's not the right place for having build scripts.
