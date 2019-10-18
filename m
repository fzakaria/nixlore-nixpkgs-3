From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Fri, 18 Oct 2019 08:25:12 +0000
Message-ID: <71291.c543595091@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-543595091
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated nixos tests to use acme-V02 endpoints.

We are currently using an outdated `boulder` version for the tests; which is not compatible with the `acme-v02` protocol.

We probably want to:

1. Extract boulder from the nixos test and declare it as a regular nixpkgs pkg.
2. Update the boulder derivation to `release-2019-10-13`

I won't have enough spare time to do that today, would someone be willing to share the migration effort here?
