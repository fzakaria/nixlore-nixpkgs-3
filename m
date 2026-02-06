From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 17:15:18 +0000
Message-ID: <487497.c3861647045@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3861647045
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206171518.y9_hCuelGQLQ13mQ5ittxPgX-Ylwh_sMo_mGYaDxS2M@z>

I'd much prefer something like that (hence why I just approved and left this one open without merging so others could chime in). I tried doing a compile of a minimal systemd with cryptsetup and ended up with multiple cryptsetups in the closure, leading me to believe something like `opengl-driver` was necessary.

If we can do this without either occurring, it would be much better.
