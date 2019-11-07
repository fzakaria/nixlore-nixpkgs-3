From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testing: Configure the login shell of the backdoor service
Date: Thu, 07 Nov 2019 10:01:31 +0000
Message-ID: <71083.c551009315@nixpkgs.nixlore.dev>
In-Reply-To: <71083@nixpkgs.nixlore.dev>
References: <71083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71083#issuecomment-551009315
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only big because you touch all of the tests, the only real changes are in:

- nixos/lib/build-vms.nix 
- nixos/lib/testing.nix
- nixos/modules/testing/test-instrumentation.nix

Right?
