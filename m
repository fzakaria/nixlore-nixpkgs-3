From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collission between postgresql and python*Packages.psycopg2
Date: Thu, 02 Feb 2017 10:35:23 +0000
Message-ID: <22311.c276922510@nixpkgs.nixlore.dev>
In-Reply-To: <22311@nixpkgs.nixlore.dev>
References: <22311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22311#issuecomment-276922510
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that's a Nix issue, and doesn't belong on this tracker. I'm closing this now since the issue can be circumvented by passing `ignoreCollisions` to `python.buildEnv.override`. If you want to have discussion on whether https://github.com/NixOS/nixpkgs/pull/18696 should be reverted we could have a separate issue about that.
