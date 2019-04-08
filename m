From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra 3.11.3 -> 3.11.4
Date: Mon, 08 Apr 2019 10:57:08 +0000
Message-ID: <58025.c480784343@nixpkgs.nixlore.dev>
In-Reply-To: <58025@nixpkgs.nixlore.dev>
References: <58025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58025#issuecomment-480784343
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@contrun pardon my poor choice of wording. The actual test remains, but the test is not actually executed by the bot because a reference to the test was removed (or never existed?) in all-tests.nix.

Can you please create an additional commit adding the test back into all-tests.nix?
