From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nixos-18.03] haskellPackages.http-link-header: disable tests
Date: Wed, 06 Jun 2018 16:17:09 +0000
Message-ID: <41592.r126450741@nixpkgs.nixlore.dev>
In-Reply-To: <41592@nixpkgs.nixlore.dev>
References: <41592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41592#pullrequestreview-126450741
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Don't edit `hackage-packages.nix`. That is a generated file. Overrides like this one belong into `configuration-common.nix`.
