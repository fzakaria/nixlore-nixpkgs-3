From: "bdarnell" <bdarnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlFull: Add http2Support for darwin
Date: Sat, 10 Feb 2018 18:19:04 +0000
Message-ID: <34339.c364677867@nixpkgs.nixlore.dev>
In-Reply-To: <34339@nixpkgs.nixlore.dev>
References: <34339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34339#issuecomment-364677867
X-GitHub-Login: bdarnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that works (with `nix-build pkgs/stdenv/darwin/make-bootstrap-tools.nix -A test
`). I'll send a PR.
