From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: grpcio: 1.9.1 -> 1.12.0
Date: Fri, 01 Jun 2018 22:39:56 +0000
Message-ID: <41300.c394027743@nixpkgs.nixlore.dev>
In-Reply-To: <41300@nixpkgs.nixlore.dev>
References: <41300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41300#issuecomment-394027743
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grpc has tests, but they are not included in the package on PyPi. This has not changed since the previous version (see: https://hydra.nixos.org/build/74606746/nixlog/2/tail). I can disable the check phase, but I don't really see why that is necessary.
