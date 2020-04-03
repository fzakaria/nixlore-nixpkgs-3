From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error is blocking jobsets
Date: Fri, 03 Apr 2020 19:06:24 +0000
Message-ID: <83647.c608609472@nixpkgs.nixlore.dev>
In-Reply-To: <83647@nixpkgs.nixlore.dev>
References: <83647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83647#issuecomment-608609472
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We reverted https://github.com/NixOS/nixpkgs/pull/73966 so this particular instance that triggered https://github.com/NixOS/nix/issues/3462 is no longer happening and the evals are running: https://hydra.nixos.org/job/nixos/release-20.03/tested#tabs-status
