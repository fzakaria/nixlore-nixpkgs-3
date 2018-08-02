From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Thu, 02 Aug 2018 15:19:37 +0000
Message-ID: <44276.c409964344@nixpkgs.nixlore.dev>
In-Reply-To: <44276@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#issuecomment-409964344
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh about making `$(nix-build -A python27Packages.carbon)/lib/python2.7/site-packages/opt/graphite/lib/` a Python package: this should ideally be done by upstream right?
