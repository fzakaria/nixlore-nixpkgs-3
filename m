From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsynapsed: 0.6.0 -> 0.7.1
Date: Wed, 30 Dec 2026 22:18:03 +0000
Message-ID: <609543.c8236389903@nixpkgs.nixlore.dev>
In-Reply-To: <609543@nixpkgs.nixlore.dev>
References: <609543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609543#issuecomment-8236389903
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified `/nix/store/93iwlf1cm7cq43d80rhmac6vm65x6nw6-unsynapsed-0.7.1/bin/UnSynapsed` locally.

`--catalog` works, and the GUI can remap keys. I'm still hitting a bug on the Hypershift layer, but that was on v0.6.0 too. The main layer works and it seems this time the layer-0 mapping was saved on-device (at least the UI said so, didn't verified this).
