From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ollama: 0.40.19 -> 0.40.21
Date: Tue, 29 Dec 2026 14:58:14 +0000
Message-ID: <608944.r6546721659@nixpkgs.nixlore.dev>
In-Reply-To: <608944@nixpkgs.nixlore.dev>
References: <608944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608944#pullrequestreview-6546721659
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on my NixOS system, and `NIXPKGS_ALLOW_UNFREE=1 nix-build -A ollama.tests` passes.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
