From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for PEP 513 "manylinux1" wheels
Date: Tue, 03 Dec 2019 07:28:57 +0000
Message-ID: <71935.c561037597@nixpkgs.nixlore.dev>
In-Reply-To: <71935@nixpkgs.nixlore.dev>
References: <71935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71935#issuecomment-561037597
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one `manylinux1`-compatible Python derivation available in the open-source:
https://github.com/digital-asset/daml/blob/05e691f55852fbb207f0e43cf23bb95b95866ba3/nix/tools/python36/default.nix

It even has tests:
https://github.com/digital-asset/daml/tree/05e691f55852fbb207f0e43cf23bb95b95866ba3/dev-env/tests/manylinux1
