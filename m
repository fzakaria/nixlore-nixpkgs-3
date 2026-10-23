From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Fri, 23 Oct 2026 17:16:11 +0000
Message-ID: <513841.c6370571387@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#issuecomment-6370571387
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023171611.nzlRJ25G1QEBeZRMD7lhRLDwRnpLlXN8JNqHEeL_i-E@z>

I attempted to fix up this PR for a bit and eventually ran into more fastflowlm updates moving to radically different dependencies and requiring cmake patches. I decided it's probably better done out-of-tree so I'm using https://github.com/noamsto/nix-amd-ai now instead.
