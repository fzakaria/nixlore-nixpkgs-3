From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc1001: init at 10.0.1-rc1
Date: Sat, 21 Nov 2026 15:34:22 +0000
Message-ID: <589534.c7064980488@nixpkgs.nixlore.dev>
In-Reply-To: <589534@nixpkgs.nixlore.dev>
References: <589534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589534#issuecomment-7064980488
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121153422.YvtbsTcRjah7vgm4Y0as77fhlJtyxihRXfSaSn9XRv8@z>

Instead of copying an existing file, can you just add a minimal one, i.e. just the core packages set to `null`. You can find that list using `ghc-pkg list`. The list changes a bit between versions.
