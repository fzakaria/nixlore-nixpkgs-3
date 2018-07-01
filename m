From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Sun, 01 Jul 2018 20:01:50 +0000
Message-ID: <42619.c401629596@nixpkgs.nixlore.dev>
In-Reply-To: <42619@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#issuecomment-401629596
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I added tests for the base58 package and pruned the extra variables.

Unfortunately the block-io package needs an API key to run the tests, so I disabled them with a link to the relevant line upstream.
