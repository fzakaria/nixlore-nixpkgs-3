From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra 3.11.3 -> 3.11.4
Date: Mon, 08 Apr 2019 02:03:46 +0000
Message-ID: <58025.c480658181@nixpkgs.nixlore.dev>
In-Reply-To: <58025@nixpkgs.nixlore.dev>
References: <58025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58025#issuecomment-480658181
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the cassandra test may have been removed from `nixos/tests/all-tests.nix` at some point? @contrun do you mind adding the cassandra test back to this file so we can run tests here?
