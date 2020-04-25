From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 1.0.20200401 -> 1.0.20200413
Date: Sat, 25 Apr 2020 09:23:21 +0000
Message-ID: <85984.r400376141@nixpkgs.nixlore.dev>
In-Reply-To: <85984@nixpkgs.nixlore.dev>
References: <85984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85984#pullrequestreview-400376141
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests are failing on this branch for me with `babmn015k8ymmnb4v973bmv3shpd20zd-unit-script-wireguard-wg0-start[678]: modprobe: FATAL: Module wireguard not found in directory /run/current-system/kernel-modules/lib/modules/5.4.35`.

Tests are passing on `master`.
