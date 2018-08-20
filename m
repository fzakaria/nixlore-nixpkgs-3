From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Mon, 20 Aug 2018 23:53:52 +0000
Message-ID: <44340.r147861696@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#pullrequestreview-147861696
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Regarding the test, I can successfully run `nix-build nixos/tests/elk.nix` on my Mac Book Pro mid 2015 running NixOS 18.03. Maybe a `t2.xlarge` can't run VMs?

Do you have some statements available that create an index on elasticsearch and an `actionYAML` definition that deletes that index? Then I can try running that test to see if it works.
