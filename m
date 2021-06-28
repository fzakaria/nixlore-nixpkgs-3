From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Mon, 28 Jun 2021 17:34:39 +0000
Message-ID: <59999.c869878661@nixpkgs.nixlore.dev>
In-Reply-To: <59999@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#issuecomment-869878661
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently wrote https://fzakaria.com/2021/06/27/java-nix-reproducibility.html
Curious about the delta between the hook and other canonicalization vs. just adding _strip-nondeterminism_ to the fixupPhase?
