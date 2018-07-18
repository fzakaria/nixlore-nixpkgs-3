From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add recurseOnHydra function
Date: Wed, 18 Jul 2018 11:01:45 +0000
Message-ID: <43670.c405893354@nixpkgs.nixlore.dev>
In-Reply-To: <43670@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670#issuecomment-405893354
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of the time this is what is actually wanted.

Sometimes, perhaps, but in case of the package sets that's not true; users want to be able to find packages.

> This will significantly improve times to run ‘nix-env -qa’

Search times for users are improved with the `nix search` command which uses a cache.

> But that also means those packages are all undiscoverable now?

Correct
