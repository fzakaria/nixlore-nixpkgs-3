From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 62: docker-18.09.2: 1 advisory
Date: Thu, 23 Jan 2020 21:38:32 +0000
Message-ID: <56359.c577888978@nixpkgs.nixlore.dev>
In-Reply-To: <56359@nixpkgs.nixlore.dev>
References: <56359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56359#issuecomment-577888978
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in unstable with https://github.com/NixOS/nixpkgs/commit/09080380ee9406259f9ab39e07481b25b170fffb#diff-7eb1506cdd2e993fea63f74a11fbc75b , see https://github.com/docker/docker-ce/releases/tag/v18.06.2-ce

nixos-18.09 is EOL.

The vulnerability is in runc, which is also fixed since https://github.com/NixOS/nixpkgs/commit/28a2dd802464ea90047a97bb8d635bdb1353343b#diff-ead8893876b0b540e23f01bb2661d090, see https://github.com/opencontainers/runc/releases/tag/v1.0.0-rc7
