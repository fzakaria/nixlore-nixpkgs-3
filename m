From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 701_b -> 806
Date: Sat, 02 Dec 2017 10:32:52 +0000
Message-ID: <32208.c348683151@nixpkgs.nixlore.dev>
In-Reply-To: <32208@nixpkgs.nixlore.dev>
References: <32208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32208#issuecomment-348683151
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-I` option just extends Nix search path, so `-I nix.useSandbox=true` will not enable the sandbox. If `nix-info --sandbox` says `sandbox: yes`, you can build in the sandbox with `nix-build /home/synthetica/devel/nixpkgs -A j`.
