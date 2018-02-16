From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: invariant violation: no "data" output for enableSeparateDataOuput with custom outputs
Date: Fri, 16 Feb 2018 16:14:15 +0000
Message-ID: <35032.c366280706@nixpkgs.nixlore.dev>
In-Reply-To: <35032@nixpkgs.nixlore.dev>
References: <35032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35032#issuecomment-366280706
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In our case the package produces multiple binaries and it would be useful to retain the multiple outputs capability because they get used in different scenarios (multiple services, integration tests, DB migration tests, test logs).

I guess we could create more derivations from this one to split the outputs manually.
