From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (nixos-unstable)
Date: Sun, 18 Nov 2018 16:00:11 +0000
Message-ID: <50511.c439703425@nixpkgs.nixlore.dev>
In-Reply-To: <50511@nixpkgs.nixlore.dev>
References: <50511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50511#issuecomment-439703425
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Hmm, it's possible to add the `assert` and require that `intl` is manually set to `false`… would that do the job? It may be a harsh bump for stable-channel users, but it's likely better than leaving it go unnoticed indeed? Also, Darwin users are more or less pushed towards `nixpkgs-unstable` anyway IIRC, so it may be less big a deal than it'd have been had it been on all linuxes.
