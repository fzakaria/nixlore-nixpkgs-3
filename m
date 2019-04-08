From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't be used to cross-build packages.
Date: Mon, 08 Apr 2019 00:31:55 +0000
Message-ID: <40934.c480647303@nixpkgs.nixlore.dev>
In-Reply-To: <40934@nixpkgs.nixlore.dev>
References: <40934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40934#issuecomment-480647303
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Why was this closed? The test in the original issue report still fails. Right now (12bb60fc18e0b4d1a45f4953ec0b8be034508c2f) `compiler-rt-5.0.2-aarch64-unknown-linux-gnu` seems broken. Is there a pending PR somewhere that fixes this?
