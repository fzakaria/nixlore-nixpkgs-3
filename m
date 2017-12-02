From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 701_b -> 806
Date: Sat, 02 Dec 2017 06:07:13 +0000
Message-ID: <32208.c348671454@nixpkgs.nixlore.dev>
In-Reply-To: <32208@nixpkgs.nixlore.dev>
References: <32208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32208#issuecomment-348671454
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/usr/bin/env` is not available in the sandbox (https://hydra.nixos.org/build/65198033), fixed in 7b1489e1a1456bc4de19927b6ed5e7d3ee2f04de. Are you sure you have tested using sandboxing?
