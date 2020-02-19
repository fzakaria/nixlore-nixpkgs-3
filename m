From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.amqp-utils: fix amqp-0.19 dependency
Date: Wed, 19 Feb 2020 08:52:31 +0000
Message-ID: <80509.c588106034@nixpkgs.nixlore.dev>
In-Reply-To: <80509@nixpkgs.nixlore.dev>
References: <80509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80509#issuecomment-588106034
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @cdepillabout . https://www.stackage.org/lts-15.0 lists amqp-0.19.1, but configuration-hackage2nix.yaml in haskell-updates is still LTS-14.25 with amqp-0.18.3 listed. Maybe I only need to wait some hours until this is updated to LTS-15.0 and my PR can be closed anyway?

And I was not aware that I could put my package into stackage, and I will find out how to do this. Thank you for the hint!
