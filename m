From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.1 -> 2.1.20180706
Date: Fri, 24 Aug 2018 13:49:30 +0000
Message-ID: <43186.c415764478@nixpkgs.nixlore.dev>
In-Reply-To: <43186@nixpkgs.nixlore.dev>
References: <43186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43186#issuecomment-415764478
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm this is a development snapshot, not a tagged release, and it broke the [bittorrent test](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.bittorrent.x86_64-linux/all).
Reverted in 00aee56f3d6ce95b8c179b14654edb931bc91340

Can you limit future auto-updates to tagged releases?
