From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Thu, 24 Dec 2026 14:23:15 +0000
Message-ID: <471466.c8036064502@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-8036064502
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke configs with `tunnel_pass` under `location/if`. `0.13.1` fixes it for me (https://github.com/MegaManSec/Gixy-Next/pull/257 fixes it upstream):
- https://github.com/NixOS/nixpkgs/pull/606936
