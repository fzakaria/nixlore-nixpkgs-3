From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statsd: repackage with node2nix
Date: Sat, 04 Nov 2017 18:55:09 +0000
Message-ID: <31235.c341921291@nixpkgs.nixlore.dev>
In-Reply-To: <31235@nixpkgs.nixlore.dev>
References: <31235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31235#issuecomment-341921291
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 The `fast-cli` breakage is indeed unrelated. I fixed this package some time ago, but it appears to be broken again.

Have you also tested the NixOS module that runs it as a service? I think you also need to update the package reference there and check whether the service still works.
