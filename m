From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build error for llvm_5 on NixOS (unstable)
Date: Wed, 03 Jan 2018 19:33:45 +0000
Message-ID: <33369.c355104886@nixpkgs.nixlore.dev>
In-Reply-To: <33369@nixpkgs.nixlore.dev>
References: <33369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33369#issuecomment-355104886
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proof-of-concept for building 'only' manpages: https://github.com/dtzWill/nixpkgs/tree/feature/llvm-manpages-slim
(llvm_4 only, llvm_5 should just be more of the same)

Bummer about #24717 -- perhaps we should just leave these as separate derivations (that need to be installed separately) instead of the current sometimes-you-get-manpages-but-only-if-you-install-to-system-or-something behavior?
