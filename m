From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Wed, 26 Jun 2019 01:54:26 +0000
Message-ID: <61589.c505685782@nixpkgs.nixlore.dev>
In-Reply-To: <61589@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#issuecomment-505685782
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial revert. I don't have the time/energy to go any further on this at the moment. Important to get this fixed now, though.

See https://github.com/NixOS/nixpkgs/commit/4243732992b6a0cbafefe17c57c91adda86e86b5 for proposal. Note that this is based on https://github.com/NixOS/nixpkgs/pull/63786 which I'll wait to be merged before going ahead with this.

ping @flokli and @thorstenweber83
