From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Thu, 17 Dec 2026 00:37:04 +0000
Message-ID: <581268.c7790661380@nixpkgs.nixlore.dev>
In-Reply-To: <581268@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#issuecomment-7790661380
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.56.0 on this branch. The Go module set and the web dependencies both moved between 1.54.1 and 1.56.0, so the vendor hash and the npm deps hash are refreshed alongside the source hash rather than the version string alone.

`nixpkgs-review` on this head: 1 package built, x86_64-linux. The check phase runs 85 packages, with `tests/canary` and `tests/upgrade` skipped as setup failures because they are build-tag gated.
