From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Fix for legacy fetch cargo
Date: Sun, 16 Feb 2020 01:36:16 +0000
Message-ID: <80153.c586659092@nixpkgs.nixlore.dev>
In-Reply-To: <80153@nixpkgs.nixlore.dev>
References: <80153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80153#issuecomment-586659092
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've searched through Hydra and sent pre-emptive upgrade PRs to fix the broken pkgs, so this is less urgent, but should still be merged regardless.  I currently have it targeting master but LMK if I should re-rebase it back to staging.

It looks like out of the ~220 Rust applications, ~10 of them were depending on the writable cargo vendor dir.
