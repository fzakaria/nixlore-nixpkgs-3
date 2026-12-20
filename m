From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.b2sdk: 2.12.0 -> 2.13.6
Date: Sun, 20 Dec 2026 07:56:22 +0000
Message-ID: <564142.c7882960280@nixpkgs.nixlore.dev>
In-Reply-To: <564142@nixpkgs.nixlore.dev>
References: <564142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564142#issuecomment-7882960280
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`backblaze-b2` is failing because the current version in Nixpkgs is not compatible with this new version, while a new version of `backblaze-b2` needs some updates to its package.nix before it can build. I will work on that update. For now, I'll accept this change, temporarily breaking `backblaze-b2`.
