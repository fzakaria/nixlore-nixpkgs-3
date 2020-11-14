From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Sat, 14 Nov 2020 23:47:22 +0000
Message-ID: <32084.c727282128@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-727282128
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arapov Using `fetchurl` for dynamically generated patches (e.g. those from GitHub) is not safe since the file can change in the future. You might be better just inlining the patch into the source tree (or re-adding the renames in `fetchpatch`’s `postFetch` attribute).

@jtojnar, why `fetchpatch` is not fixed the way it respects moves/renames?
