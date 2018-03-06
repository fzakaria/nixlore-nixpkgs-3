From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.8.2 -> 4.8.3
Date: Tue, 06 Mar 2018 22:14:30 +0000
Message-ID: <36388.c370948208@nixpkgs.nixlore.dev>
In-Reply-To: <36388@nixpkgs.nixlore.dev>
References: <36388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36388#issuecomment-370948208
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't think so. I just started the build with a dummy hash and  got exactly the same hash as ofborg in the error log. neither the git revision nor the submodule commits have changed recently. If this was a general problem, we would have encountered it many times already when building xen. I thik it's just nix-prefetch-git.
