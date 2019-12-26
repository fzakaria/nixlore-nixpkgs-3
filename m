From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: explicitly load kernel modules
Date: Thu, 26 Dec 2019 02:57:38 +0000
Message-ID: <76487.c568955392@nixpkgs.nixlore.dev>
In-Reply-To: <76487@nixpkgs.nixlore.dev>
References: <76487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76487#issuecomment-568955392
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst From the fact that this change fixes the networking issue I conclude that docker does indeed load `veth`. I don't know whether it's always loaded on daemon initialization or on demand when a network is created.
