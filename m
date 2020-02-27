From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide Drop unneeded go 1.12 overrides
Date: Thu, 27 Feb 2020 07:00:33 +0000
Message-ID: <81159.c591814919@nixpkgs.nixlore.dev>
In-Reply-To: <81159@nixpkgs.nixlore.dev>
References: <81159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81159#issuecomment-591814919
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change LGTM.

`nixpkgs-review pr` passed ok with 11 package built:
cockroachdb curlie git-lfs gobetween grpcui magnetico nomad terraform-full terraform-providers.elasticsearch terraform_0_11-full terragrunt

nixos/tests passed:
* cockroachdb
* magnetico
