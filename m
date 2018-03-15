From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Thu, 15 Mar 2018 20:31:27 +0000
Message-ID: <36842.c373513129@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373513129
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added one more test, `youtube-dl` handling a really trivial generic page correctly.

@grahamc what would be your requirements/preferences for eventual integration of Nixpkgs tests in a way similar to the integration of NixOS tests? `nix-build --no-out-link 'nixpkgs/tests/default.nix' -A coreutils-versions` is expected to work.
