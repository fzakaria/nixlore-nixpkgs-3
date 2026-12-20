From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: exclude default files recursively
Date: Sun, 20 Dec 2026 18:21:16 +0000
Message-ID: <590057.r6431762031@nixpkgs.nixlore.dev>
In-Reply-To: <590057@nixpkgs.nixlore.dev>
References: <590057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590057#pullrequestreview-6431762031
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Validated locally against `nix-shell --run treefmt`; the single `*` correctly matches recursively, including the relevant nested `pnpm-lock.yaml` files.

LGTM, thanks. Sorry for the delay landing this!

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
