From: "sivertb" <sivertb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: Support building with NaCl
Date: Fri, 21 Aug 2015 19:28:49 +0000
Message-ID: <8560.c133537604@nixpkgs.nixlore.dev>
In-Reply-To: <8560@nixpkgs.nixlore.dev>
References: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560#issuecomment-133537604
X-GitHub-Login: sivertb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did originally download the NaCl toolchains separately, and specified the toolchain path with `pnacl_newlib_toolchain` as described in http://www.chromium.org/nativeclient/pnacl/building-pnacl-components-for-distribution-packagers, but I ran into some trouble with stamp files. Can't recall if the trouble was with version 42 (no longer a problem) or newer. It would probably be possible to get this working with some fiddling around.
