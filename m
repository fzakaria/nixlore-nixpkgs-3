From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken node packages due to bad tarballs
Date: Mon, 03 Jun 2019 19:17:13 +0000
Message-ID: <62632.c498389483@nixpkgs.nixlore.dev>
In-Reply-To: <62632@nixpkgs.nixlore.dev>
References: <62632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62632#issuecomment-498389483
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A patch mitigating this issue has been merged in `node2nix` (https://github.com/svanderburg/node2nix/pull/126 and https://github.com/svanderburg/node2nix/commit/4054c148edb6a1926eeab987803fe4777101c8a1).

Repairing the broken packages in `unstable` might require updating `node2nix` in nixpkgs. CC @svanderburg.
