From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jactionlint: 2.7.1 -> 3.0.0; rename to arbitre
Date: Fri, 18 Dec 2026 02:29:49 +0000
Message-ID: <604031.c7828122874@nixpkgs.nixlore.dev>
In-Reply-To: <604031@nixpkgs.nixlore.dev>
References: <604031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604031#issuecomment-7828122874
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218022949.Lbz5uu1B987WU9GTiZbA64hVs0DXOwyHR5GxdyWlW0Y@z>

https://github.com/jdx/arbitre/blob/76be7e630415a14aec8e1013e2e6ce3c377ae7c9/crates/arbitre/src/linter/baseline.rs#L399 : `set_permissions(..., 0o4700) (setuid bit)` fails with EPERM inside Nix's Linux build sandbox

I'll do a PR upstream
