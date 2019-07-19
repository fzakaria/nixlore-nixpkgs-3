From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv cannot be built with keepDebugInfo
Date: Fri, 19 Jul 2019 12:34:11 +0000
Message-ID: <64980.c513211985@nixpkgs.nixlore.dev>
In-Reply-To: <64980@nixpkgs.nixlore.dev>
References: <64980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64980#issuecomment-513211985
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm probably out of my depth here! I'm trying to build a whole environment with debug symbols kept for everything. I got the advice to use an overlay from this discussion: https://discourse.nixos.org/t/globally-disable-stripping-of-debug-symbols/3443. Naively I would have expected it to work but I don't really understand `stdenv`.
