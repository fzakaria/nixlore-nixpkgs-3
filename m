From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: wrap systemPackages with hydra envvars
Date: Sat, 11 Apr 2020 06:20:46 +0000
Message-ID: <84977.c612342710@nixpkgs.nixlore.dev>
In-Reply-To: <84977@nixpkgs.nixlore.dev>
References: <84977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84977#issuecomment-612342710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch removes `HYDRA_DBI`, `HYDRA_CONFIG`, and `HYDRA_DATA` from the global environmental variables, which I can't be sure wont cause problems for all deployments.
