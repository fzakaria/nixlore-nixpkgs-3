From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 15 Aug 2017 16:54:15 +0000
Message-ID: <28029.c322524155@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-322524155
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know yet how I feel about this, but this popped into my head I figured I'd share it before I forget: I wonder if it might make sense to print the enabled hardening flags when first starting a `nix-shell`, and give a hint that they might want to tweak them with `hardening{Disable,Enable}`. The downside is that I personally don't like the thought of `nix-shell` spewing a bunch of text on each use, though that could be possibly addressed by having tools like `nix-shell` be verbose by default with some config mechanism to opt out. That's all very rough reasoning, and not directly related to this PR, but I figured I'd get that thought out in writing before I forget, FWIW.
