From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Thu, 01 Jun 2017 09:24:50 +0000
Message-ID: <26275.c305439479@nixpkgs.nixlore.dev>
In-Reply-To: <26275@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#issuecomment-305439479
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to build with `doCheck = false` and then somehow run the tests afterwards? Or maybe it can be done with `nix-build -K` and doing further work in the /tmp/nix-build-... directory?
