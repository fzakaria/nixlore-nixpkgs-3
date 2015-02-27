From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'host' input parameter to nixos modules and nixpkgs
Date: Fri, 27 Feb 2015 15:36:23 +0000
Message-ID: <6497.c76413349@nixpkgs.nixlore.dev>
In-Reply-To: <6497@nixpkgs.nixlore.dev>
References: <6497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6497#issuecomment-76413349
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the feedback! I'm going to use a nixos option then. Although I think it could be a feature that the host parameter cannot be set within a module but only within "eval-config.nix". It might be overkill, but it would make sure that the host can only be set at the root of the evaluation.
