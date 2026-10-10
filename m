From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sat, 10 Oct 2026 16:44:44 +0000
Message-ID: <572500.r5479917376@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#pullrequestreview-5479917376
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010164444.PJRc0FKStifXxbjF8YXoBh7h3V4rVk4YjZaFlG7dkzQ@z>

Self-review follow-up (written with Claude Sonnet 5.5, reviewed by me). nixpkgs-review now builds `kata-runtime` successfully on x86_64-linux and aarch64-linux. Notes on the non-obvious parts of the derivation:
