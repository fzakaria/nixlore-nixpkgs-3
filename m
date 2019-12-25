From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: explicitly load kernel modules
Date: Wed, 25 Dec 2019 18:38:50 +0000
Message-ID: <76487.c568921466@nixpkgs.nixlore.dev>
In-Reply-To: <76487@nixpkgs.nixlore.dev>
References: <76487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76487#issuecomment-568921466
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does this mean, that when `security.lockKernelModules = false`, docker will load kernel modules (the mentioned `veth`) dynamically?
