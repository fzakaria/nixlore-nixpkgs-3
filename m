From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ollama: fix cuda build
Date: Tue, 29 Dec 2026 13:06:23 +0000
Message-ID: <608899.r6545243753@nixpkgs.nixlore.dev>
In-Reply-To: <608899@nixpkgs.nixlore.dev>
References: <608899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608899#pullrequestreview-6545243753
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This fixes `NIXPKGS_ALLOW_UNFREE=1 nix-build -A ollama.tests`.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
