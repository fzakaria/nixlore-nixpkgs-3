From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Mon, 13 Aug 2018 02:44:47 +0000
Message-ID: <42838.c412395104@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-412395104
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like packages to be able to specify kernel configurations, like enabling openvswitch should set `OPENVSWITCH = yes; `. To make yes/no available to packages I put them into lib/kernel.nix. 
I can indeed move the rest ouf of lib/kernel.nix.
