From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Tue, 19 Feb 2019 11:43:12 +0000
Message-ID: <45670.c465097789@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-465097789
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot, finally all kubernetes tests are passing for https://github.com/NixOS/nixpkgs/compare/master...mayflower:k8s-refactor and certificates are generated and signed by the multirootca service that is running on the kubernetes master. 

Could you please try it against your cluster and report any failures?
I will sort the commits until this evening.
