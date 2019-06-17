From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add support for specifying additional nix paths
Date: Mon, 17 Jun 2019 09:03:17 +0000
Message-ID: <63201.c502598249@nixpkgs.nixlore.dev>
In-Reply-To: <63201@nixpkgs.nixlore.dev>
References: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201#issuecomment-502598249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not we have some functor that would modify list merge rule?

E.g. `option = mergeList [ foo ];` vs. `option = mkForce xxx [ foo ]`
