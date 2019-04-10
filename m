From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus/alertmanager: use DynamicUser instead of nobody
Date: Wed, 10 Apr 2019 15:38:36 +0000
Message-ID: <59270.r225053470@nixpkgs.nixlore.dev>
In-Reply-To: <59270@nixpkgs.nixlore.dev>
References: <59270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59270#pullrequestreview-225053470
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should add an `mkRemovedOptionModule`  entry to `nixos/modules/rename.nix` so people get warned if they used the `user` and `group` options.

Apart from that and my inline comments, lgtm
