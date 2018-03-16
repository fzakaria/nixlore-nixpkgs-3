From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Fri, 16 Mar 2018 20:58:46 +0000
Message-ID: <36739.c373843247@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-373843247
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, this PR is a complete mess now. I'd much rather focus on getting the patch that unbreaks kube-proxy merged and have a separate PR or issue regarding tests being broken on Hydra and ofborg. Thanks for all your input.
