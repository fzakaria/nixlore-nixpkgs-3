From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.talloc fails to build on aarch64
Date: Sat, 29 Jun 2019 20:52:52 +0000
Message-ID: <63043.c506986345@nixpkgs.nixlore.dev>
In-Reply-To: <63043@nixpkgs.nixlore.dev>
References: <63043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63043#issuecomment-506986345
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work for me on current nixpkgs/master. Same error as before.
Do you have any idea what might be causing it, or how I can debug the issue? I wondered if it was trying to query details about the build system, which nix was hiding for the sake of reproducibility, but if that were the case, I'd expect to see it failing more consistently, and not just when cross-compiling.
