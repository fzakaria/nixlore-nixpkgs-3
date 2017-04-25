From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.53 -> 2.55
Date: Tue, 25 Apr 2017 18:51:46 +0000
Message-ID: <25071.c297129481@nixpkgs.nixlore.dev>
In-Reply-To: <25071@nixpkgs.nixlore.dev>
References: <25071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25071#issuecomment-297129481
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

James Earl Douglas <notifications@github.com> writes:

> @grahamc Can you point me to docs on how to run the NixOS tests?  I'd like to do that for future PRs.

Sure, in this case I just ran:

    nixpkgs$ nix-build ./nixos/tests/jenkins.nix

Best,
Graham
