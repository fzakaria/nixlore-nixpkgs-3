From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Thu, 16 Aug 2018 09:21:25 +0000
Message-ID: <44937.c413481458@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-413481458
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New bootstrap tarballs are built by Hydra, see https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.stdenvBootstrapTools.x86_64-linux.dist and https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.stdenvBootstrapTools.x86_64-linux.test. You could give those a try (e.g. see if you can rebuild stdenv using them). If they work we can upload them to tarballs.nixos.org.
