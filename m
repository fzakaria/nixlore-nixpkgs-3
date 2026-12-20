From: "phenric26" <phenric26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coroot: 1.29.0 -> 1.30.3, add update script
Date: Sun, 20 Dec 2026 03:37:59 +0000
Message-ID: <604565.r6428048412@nixpkgs.nixlore.dev>
In-Reply-To: <604565@nixpkgs.nixlore.dev>
References: <604565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604565#pullrequestreview-6428048412
X-GitHub-Login: phenric26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally with `nixpkgs-review` on `x86_64-linux` (NixOS, `sandbox = true`):

- `coroot` builds cleanly.
- Smoke-tested `coroot --help`.
- Reviewed the diff       
    (`1.29.0 -> 1.30.3` bump + `passthru.updateScript = nix-update-script { };`), looks clean.

LGTM!

Reviewed-by: phenric26 <phenric26@users.noreply.github.com>
